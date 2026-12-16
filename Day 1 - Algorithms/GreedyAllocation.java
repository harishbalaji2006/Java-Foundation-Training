
import java.util.*;

public class GreedyAllocation {
    public void first_fit(int n, int[] cap) {
        int[] place = new int[cap.length];
        int[] left = new int[cap.length];
        for(int i = 0; i < cap.length; i++) {
            place[i] = cap[i];
        }
        for(int i = 0; i < n; i++) {
            for(int j = 0; j < cap.length; j++) {
                if(place[j] > 0) {
                    left[j]--;
                    place[i]++;
                    break;
                }
            }
        }
        System.out.println("First fit of " + n + " is " + Arrays.toString(place));
    }

    public static void main(String[] args) {

    }
}
