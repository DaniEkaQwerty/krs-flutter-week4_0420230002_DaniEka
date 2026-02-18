# C1
1. setState() cannot be used in a StatelessWidget because this class contains only immutable data (data that cannot be changed).
2. If setState() is removed from the button, the value of the button will not change because the UI will not rebuild.
3. KrsDetailScreen is better implemented as a StatelessWidget because there is no data that needs to be changed by something inside that class.
4. Data that should not be stored inside setState() is data that does not need to change or update the UI.

# C2
setState(() {
  selectedCredits = selectedCredits + "3";
});
The error appears because "3" is a string. If selectedCredits is an integer, it cannot be added to a string. The value should be written as a number.

# C3
To prevent the credit going bellow zero and cousing the system confusion, this if statement is needed, This condition ensures that the value does not become negative.
if (selectedCredits > 0) { setState(() { selectedCredits -= 3; }); }

# Reflection
1. Something that confused me by this week is how to start code in flutter from zero without any help from ai
2. State changes the UI because when we call setState(), Flutter rebuilds the widget. If we do not use setState(), the value may change, but the UI will not update.
3. Error that I face maybe how to use github again, the solution of it I got it in internet
4. Stateless: UI never changes, Stateful: UI can change when state changes