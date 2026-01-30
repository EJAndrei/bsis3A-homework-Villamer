# Mini Form - Flutter App

Week 2 Take-Home Homework: User Input & Forms Practice

## Features

✅ **Two Input Fields:**
- Full Name (single line)
- Message (multi-line, 3 lines)

✅ **Validation:**
- Both fields must NOT be empty
- Shows "Required" error if validation fails

✅ **Submit Button:**
- Validates form before submission
- Shows success message when submitted

✅ **Preview Section:**
- Displays submitted Name and Message
- Only appears after successful submission

## Technical Implementation

- **StatefulWidget** with `setState()`
- **Form** with **TextFormField** widgets
- **TextEditingControllers** for managing input
- **GlobalKey<FormState>** for form validation
- Multi-line message field with `maxLines: 3`

## How to Run

1. Make sure you have Flutter installed
2. Clone this repository
3. Navigate to the project folder
4. Run the following commands:

```bash
flutter pub get
flutter run
```

## Code Structure

```
lib/
└── main.dart  # Main application code
```

### Key Components:

- **nameController**: Controls the Full Name input
- **messageController**: Controls the Message input
- **formKey**: Manages form validation state
- **handleSubmit()**: Validates and processes form submission
- **Preview Card**: Shows submitted data in a styled card

## Screenshots

### Before Submission
The form with two empty fields and a Submit button.

### After Submission
The form with a preview section showing the entered Name and Message.

## Validation Rules

- **Full Name**: Cannot be empty
- **Message**: Cannot be empty

Both fields will show "Required" error message if left empty when Submit is pressed.

## Commit Message Example

```
feat: add mini form with preview
```

## Learning Outcomes

- Using StatefulWidget for state management
- Implementing Form validation
- Working with TextEditingController
- Creating multi-line text inputs
- Conditional rendering (showing preview after submit)

---

**Course:** BSIS 3A / BSIS 3B - Flutter (Android focus)  
**Assignment:** Week 2 Take-Home Homework# Mini Form - Flutter App

Week 2 Take-Home Homework: User Input & Forms Practice

## Features

✅ **Two Input Fields:**
- Full Name (single line)
- Message (multi-line, 3 lines)

✅ **Validation:**
- Both fields must NOT be empty
- Shows "Required" error if validation fails

✅ **Submit Button:**
- Validates form before submission
- Shows success message when submitted

✅ **Preview Section:**
- Displays submitted Name and Message
- Only appears after successful submission

## Technical Implementation

- **StatefulWidget** with `setState()`
- **Form** with **TextFormField** widgets
- **TextEditingControllers** for managing input
- **GlobalKey<FormState>** for form validation
- Multi-line message field with `maxLines: 3`

## How to Run

1. Make sure you have Flutter installed
2. Clone this repository
3. Navigate to the project folder
4. Run the following commands:

```bash
flutter pub get
flutter run
```

## Code Structure

```
lib/
└── main.dart  # Main application code
```

### Key Components:

- **nameController**: Controls the Full Name input
- **messageController**: Controls the Message input
- **formKey**: Manages form validation state
- **handleSubmit()**: Validates and processes form submission
- **Preview Card**: Shows submitted data in a styled card

## Screenshots

### Before Submission
The form with two empty fields and a Submit button.

### After Submission
The form with a preview section showing the entered Name and Message.

## Validation Rules

- **Full Name**: Cannot be empty
- **Message**: Cannot be empty

Both fields will show "Required" error message if left empty when Submit is pressed.

## Commit Message Example

```
feat: add mini form with preview
```

## Learning Outcomes

- Using StatefulWidget for state management
- Implementing Form validation
- Working with TextEditingController
- Creating multi-line text inputs
- Conditional rendering (showing preview after submit)

---

**Course:** BSIS 3A / BSIS 3B - Flutter (Android focus)  
**Assignment:** Week 2 Take-Home Homework