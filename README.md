# AFS - Assessment Feedback System

## 🎯 Complete Working Project - Ready to Run!

This is a complete Java Swing application with proper OOP concepts including:
- ✅ **Abstraction** (Person abstract class)
- ✅ **Inheritance** (All person classes extend Person)
- ✅ **Encapsulation** (Private fields with getters/setters)
- ✅ **Polymorphism** (User interface, method overriding)
- ✅ **Singleton Pattern** (FileManager)
- ✅ **Service Layer** (Business logic separation)
- ✅ **Modern UI** (Sidebar navigation like your screenshot)

## 📁 Project Structure

```
AFS_Project/
├── src/
│   └── afs/
│       ├── AFS.java (Main Entry Point)
│       ├── academicLeader/
│       │   ├── service/
│       │   │   ├── ModuleService.java
│       │   │   ├── LecturerAssignmentService.java
│       │   │   └── ReportService.java
│       │   └── ui/
│       │       └── AcademicLeaderDashboard.java (Modern Sidebar UI)
│       ├── commonModel/
│       │   ├── Person.java (Abstract)
│       │   ├── User.java (Interface)
│       │   ├── AcademicLeader.java
│       │   ├── Admin.java
│       │   ├── Lecturer.java
│       │   ├── Student.java
│       │   ├── Module.java
│       │   ├── AssessmentType.java
│       │   ├── Result.java
│       │   ├── Feedback.java
│       │   └── GradingSystem.java
│       ├── commonService/
│       │   ├── FileManager.java (Singleton)
│       │   ├── LoginService.java
│       │   └── Validation.java
│       └── commonUi/
│           └── LoginFrame.java (Modern gradient UI)
├── *.txt (All 11 data files)
├── compile.bat (Windows compile script)
├── run.bat (Windows run script)
├── compile.sh (Linux/Mac compile script)
└── run.sh (Linux/Mac run script)
```

## 🚀 How to Run

### Option 1: Using Scripts (Easiest)

**Windows:**
```
compile.bat
run.bat
```

**Linux/Mac:**
```
chmod +x compile.sh run.sh
./compile.sh
./run.sh
```

### Option 2: Using Command Line

**Compile:**
```
cd AFS_Project
javac -d bin -sourcepath src src/afs/AFS.java src/afs/**/*.java
```

**Run:**
```
java -cp bin afs.AFS
```

### Option 3: Using NetBeans

1. Open NetBeans
2. File → Open Project
3. Browse to `AFS_Project` folder
4. Right-click project → Run

## 🔐 Login Credentials

| Role | User ID | Password |
|------|---------|----------|
| **Academic Leader** | AL001 | leader123 |
| Admin | A001 | admin123 |
| Lecturer | L001 | lect123 |
| Student | S001 | student123 |

## ✨ Features Implemented

### ✅ Login System
- Modern gradient UI
- Validation
- Role-based routing

### ✅ Academic Leader Dashboard (Complete)
- **Modern sidebar navigation** (matching your screenshot)
- **Dashboard with statistics cards**:
  * Total Modules count
  * Active Lecturers count
  * Classes count
  * Reports Pending count
- **Module Management**:
  * View all modules
  * Create new module
  * Update module
  * Delete module
- **Lecturer Assignment**: Assign lecturers to modules
- **Reports & Analytics**: View performance reports
- **My Profile**: View and edit profile
- **Logout**: Return to login screen

### 🎨 UI Design
- Dark navy sidebar (#2C3E50)
- Light gray content area (#ECF0F1)
- White cards with statistics
- Hover effects on buttons
- Active button highlighting
- Professional typography

## 🏗️ OOP Concepts Demonstrated

### 1. Abstraction
```java
public abstract class Person {
    // Abstract methods
    public abstract String getRole();
    public abstract String toFileString();
    public abstract void displayInfo();
}
```

### 2. Inheritance
```java
public class AcademicLeader extends Person implements User {
    // Inherits from Person, implements User
}
```

### 3. Encapsulation
```java
private String id;
private String name;
// Private fields with public getters/setters
public String getId() { return id; }
```

### 4. Polymorphism
```java
Person person = loginService.login(userId, password);
// Can be Admin, AcademicLeader, Lecturer, or Student
person.displayInfo(); // Calls appropriate method
```

### 5. Interface Implementation
```java
public interface User {
    boolean authenticate(String password);
    void updateProfile(String contactNo, String password);
}
```

### 6. Singleton Pattern
```java
public class FileManager {
    private static FileManager instance;
    public static FileManager getInstance() {
        if (instance == null) {
            instance = new FileManager();
        }
        return instance;
    }
}
```

## 📊 Data Files

All data files are in CSV format:

1. **user.txt** - User credentials
2. **Admin.txt** - Admin details
3. **AcademicLeader.txt** - Academic Leader details
4. **Lecturer.txt** - Lecturer details
5. **Student.txt** - Student details
6. **Modules.txt** - Module information
7. **AssessmentTypes.txt** - Assessment types
8. **Results.txt** - Student results
9. **Feedback.txt** - Lecturer feedback
10. **GradingSystem.txt** - Grading system
11. **StudentClass.txt** - Class registrations

## 🔧 System Requirements

- Java JDK 8 or higher
- Any OS (Windows, Linux, macOS)
- 100MB free disk space

## 📝 Next Steps

To add other roles (Admin, Lecturer, Student):

1. Copy `academicLeader` folder structure
2. Create service classes for that role
3. Create dashboard UI (similar to AcademicLeaderDashboard)
4. Update LoginFrame to route to new dashboard

## ⚠️ Important Notes

- All `.txt` files must be in the project root (same level as src/)
- Do NOT move data files inside src/
- Main class is `afs.AFS`
- Academic Leader features are fully functional
- Other roles show "coming soon" message

## 🎓 Academic Leader Features Working

✅ Login authentication  
✅ Dashboard with live statistics  
✅ Module management (CRUD operations)  
✅ Sidebar navigation  
✅ Modern responsive UI  
✅ Profile viewing  
✅ Logout functionality  

## 📞 Support

For issues:
1. Ensure all .txt files are in project root
2. Check Java version: `java -version`
3. Verify compilation: All .class files should be in bin/
4. Check console for error messages

---

**Developed for APU Assessment Feedback System**
