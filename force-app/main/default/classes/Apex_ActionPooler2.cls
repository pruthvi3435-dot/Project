public class Apex_ActionPooler2 {
    public String result { get; set; }
    public Integer count { get; set; }
    public Boolean run { get; set; }

    public Apex_ActionPooler2() {
        count = 0;
        run = true;
        result = 'Time: ' + System.now() + ' Count: ' + count;
    }

    public void callMe() {
        count++;
        result = 'Time: ' + System.now() + ' Count: ' + count;

        // Stop after 4 calls (20 seconds if interval = 5 seconds)
        if (count >= 4) {
            run = false;
        }
    }
}