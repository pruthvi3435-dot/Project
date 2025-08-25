public class DualListController {

    // List of items in the left box (each item is a SelectOption with value & label)
    public List<SelectOption> leftValues { get; set; }
    
    // List of items in the right box
    public List<SelectOption> rightValues { get; set; }
    
    // Stores what the user selected from the left box
    public List<String> selectedLeft { get; set; }
    
    // Stores what the user selected from the right box
    public List<String> selectedRight { get; set; }

    // Constructor: Runs automatically when the page loads for the first time
    public DualListController() {
        // Create a new list for leftValues
        leftValues = new List<SelectOption>();

        // Add fruits to the left box
        leftValues.add(new SelectOption('Apple', 'Apple'));
        leftValues.add(new SelectOption('Banana', 'Banana'));
        leftValues.add(new SelectOption('Cherry', 'Cherry'));
        leftValues.add(new SelectOption('Mango', 'Mango'));
        leftValues.add(new SelectOption('Orange', 'Orange'));

        // Start with an empty right box
        rightValues = new List<SelectOption>();
    }

    // Method to move selected items from LEFT → RIGHT
    public void addToRight() {
        // Check if user selected anything in the left box
        if(selectedLeft != null && !selectedLeft.isEmpty()) {

            // Step 1: Add selected items to rightValues
            for(String val : selectedLeft) {
                // Create a SelectOption object for each selected value
                SelectOption opt = new SelectOption(val, val);
                // Add it to the right box
                rightValues.add(opt);
            }

            // Step 2: Remove the selected items from leftValues
            List<SelectOption> updatedLeftList = removeSelected(leftValues, selectedLeft);
            leftValues = updatedLeftList;

            // Step 3: Clear the selected list so nothing remains selected
            selectedLeft.clear();
        }
    }

    // Method to move selected items from RIGHT → LEFT
    public void removeFromRight() {
        // Check if user selected anything in the right box
        if(selectedRight != null && !selectedRight.isEmpty()) {

            // Step 1: Add selected items to leftValues
            for(String val : selectedRight) {
                // Create a SelectOption object for each selected value
                SelectOption opt = new SelectOption(val, val);
                // Add it to the left box
                leftValues.add(opt);
            }

            // Step 2: Remove the selected items from rightValues
            List<SelectOption> updatedRightList = removeSelected(rightValues, selectedRight);
            rightValues = updatedRightList;

            // Step 3: Clear the selected list so nothing remains selected
            selectedRight.clear();
        }
    }

    // Helper method: Removes given items from a list and returns the updated list
    private List<SelectOption> removeSelected(List<SelectOption> source, List<String> toRemove) {
        // Make a new list to store items that are NOT removed
        List<SelectOption> newList = new List<SelectOption>();

        // Go through each item in the original list
        for(SelectOption opt : source) {
            // If the current item's value is NOT in the remove list
            if(!toRemove.contains(opt.getValue())) {
                // Keep it in the new list
                newList.add(opt);
            }
        }

        // Return the new list without the removed items
        return newList;
    }
}