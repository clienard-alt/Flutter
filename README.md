# Student Record System

A Flutter application for managing student records with local storage using Hive database and full CRUD operations.

## Features

- ✅ **Add Students**: Create new student records with comprehensive information
- ✅ **View Students**: Browse all students with search and filter capabilities
- ✅ **Edit Students**: Update existing student information
- ✅ **Delete Students**: Remove student records with confirmation
- ✅ **Search & Filter**: Find students by name, email, course, or filter by course
- ✅ **Local Storage**: Data persisted locally using Hive database
- ✅ **Modern UI**: Beautiful, responsive interface with Material Design 3
- ✅ **Form Validation**: Comprehensive input validation and error handling

## Student Information Fields

- **Personal Information**
  - Full Name (required)
  - Age (required, 16-100)
  - Address (required)

- **Academic Information**
  - Course (required, dropdown selection)

- **Contact Information**
  - Email Address (required, validated)
  - Phone Number (required)

- **System Information**
  - Enrollment Date (auto-generated)
  - Unique ID (auto-generated)

## Available Courses

- Computer Science
- Information Technology
- Software Engineering
- Data Science
- Cybersecurity
- Web Development
- Mobile Development
- Database Management
- Network Administration
- Digital Marketing

## Getting Started

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone or download the project**
   ```bash
   git clone <repository-url>
   cd student_record_system
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters** (if needed)
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── student.dart         # Student model with Hive annotations
│   └── student.g.dart       # Generated Hive adapter
├── services/
│   └── student_service.dart # CRUD operations service
└── screens/
    ├── home_screen.dart     # Main dashboard
    ├── student_list_screen.dart # Student list with search/filter
    └── add_edit_student_screen.dart # Add/Edit student form
```

## Usage

### Adding a Student

1. From the home screen, tap "Add Student"
2. Fill in all required fields in the form
3. Tap "Add Student" to save

### Viewing Students

1. From the home screen, tap "View All Students"
2. Use the search icon to find specific students
3. Use the filter icon to filter by course
4. Tap on a student card to view details

### Editing a Student

1. From the student list, tap the menu (⋮) on a student card
2. Select "Edit"
3. Modify the information as needed
4. Tap "Update Student" to save changes

### Deleting a Student

1. From the student list, tap the menu (⋮) on a student card
2. Select "Delete"
3. Confirm the deletion in the dialog

## Technical Details

### Database
- **Hive**: NoSQL local database for Flutter
- **Type Safety**: Strongly typed with Dart
- **Persistence**: Data survives app restarts

### Architecture
- **Service Layer**: Centralized data operations
- **Model Layer**: Data structure with validation
- **UI Layer**: Reactive screens with real-time updates

### Key Dependencies
- `hive`: Local database
- `hive_flutter`: Flutter integration
- `hive_generator`: Code generation for adapters
- `build_runner`: Code generation tool

## Features in Detail

### Search Functionality
- Search by name, email, or course
- Real-time filtering as you type
- Case-insensitive search

### Form Validation
- Required field validation
- Email format validation
- Age range validation (16-100)
- Phone number format validation
- Minimum length requirements

### User Experience
- Loading states during operations
- Success/error notifications
- Confirmation dialogs for destructive actions
- Responsive design for different screen sizes
- Modern Material Design 3 components

## Troubleshooting

### Common Issues

1. **Build errors after adding dependencies**
   ```bash
   flutter clean
   flutter pub get
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

2. **Hive adapter not found**
   - Ensure `student.g.dart` is generated
   - Run `flutter packages pub run build_runner build`

3. **Database not persisting**
   - Check if Hive is properly initialized in `main.dart`
   - Ensure the box is opened before use

## Future Enhancements

- [ ] Export/Import functionality
- [ ] Student photo upload
- [ ] Advanced reporting
- [ ] Backup to cloud storage
- [ ] Offline sync capabilities
- [ ] Student performance tracking
- [ ] Course management system

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is open source and available under the MIT License.
