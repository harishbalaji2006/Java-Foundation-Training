delimiter $$

create trigger trg_admission_before_insert_capacity
before insert on admissions
for each row
begin
    if new.status = 'admitted' then
        update wards
        set occupied_beds = occupied_beds + 1
        where ward_id = new.ward_id
          and occupied_beds < capacity;

        if row_count() = 0 then
            signal sqlstate '45000'
            set message_text = 'admission rejected: ward has no available beds';
        end if;
    end if;
end $$

create trigger trg_admission_before_update_capacity
before update on admissions
for each row
begin
    if old.status = 'admitted'
       and (new.status <> 'admitted' or new.ward_id <> old.ward_id) then
        update wards
        set occupied_beds = occupied_beds - 1
        where ward_id = old.ward_id;
    end if;

    if new.status = 'admitted'
       and (old.status <> 'admitted' or new.ward_id <> old.ward_id) then
        update wards
        set occupied_beds = occupied_beds + 1
        where ward_id = new.ward_id
          and occupied_beds < capacity;

        if row_count() = 0 then
            signal sqlstate '45000'
            set message_text = 'admission update rejected: destination ward is full';
        end if;
    end if;
end $$

create trigger trg_admission_after_insert_audit
after insert on admissions
for each row
begin
    insert into admission_audit
    (admission_id, action_type, new_patient_name, new_ward_id,
     new_admission_date, new_status, changed_by)
    values
    (new.admission_id, 'insert', new.patient_name, new.ward_id,
     new.admission_date, new.status, user());
end $$

create trigger trg_admission_after_update_audit
after update on admissions
for each row
begin
    insert into admission_audit
    (admission_id, action_type,
     old_patient_name, new_patient_name,
     old_ward_id, new_ward_id,
     old_admission_date, new_admission_date,
     old_status, new_status, changed_by)
    values
    (new.admission_id, 'update',
     old.patient_name, new.patient_name,
     old.ward_id, new.ward_id,
     old.admission_date, new.admission_date,
     old.status, new.status, user());
end $$

create trigger trg_admission_after_delete_audit
after delete on admissions
for each row
begin
    if old.status = 'admitted' then
        update wards
        set occupied_beds = occupied_beds - 1
        where ward_id = old.ward_id;
    end if;

    insert into admission_audit
    (admission_id, action_type, old_patient_name, old_ward_id,
     old_admission_date, old_status, changed_by)
    values
    (old.admission_id, 'delete', old.patient_name, old.ward_id,
     old.admission_date, old.status, user());
end $$

delimiter ;
