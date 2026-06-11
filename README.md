# Sports Day Registration and Management System

This project is a comprehensive School Sports Day Registration and Management System, originally developed as my School Based Assessment for the Hong Kong Diploma of Secondary Education Examination, Information and Communication Technology (ICT) curriculum. 

It features a Command-Line Interface (CLI) built with Python, backed by a relational MySQL database, and utilizes CSV files for supplemental credential management. It serves as a showcase project demonstrating my foundational skills in backend development and database schema design prior to entering university.

---

## 🛠️ Tech Stack

- **Backend Language**: Python 3.11
- **Database**: MySQL (via `mysql.connector` driver)
- **Core Libraries**: 
  - `tabulate`: Used for rendering clean, structured tabular data within the CLI.
  - `os`: Used for secure handling of system environment variables.

---

## 💾 Database Configuration & Restoration

The repository includes a comprehensive database dump file named **`database_setup.sql`**. To restore and run this project locally, please follow these steps:

1. Open your local MySQL Server instance (or MySQL Workbench).
2. Create a new database named `sports_day_registration_and_management_system`.
3. Execute the `database_setup.sql` script. This will automatically generate the required database schemas (e.g., `teacher_login`, `student_login`) and populate them with mock testing data.

---

## 🚀 Future Pathway & Security Enhancements

As this project was initially developed for an academic curriculum, certain architectural choices were simplified. To transition this into a production-grade application, I plan to implement the following enhancements during my university studies:

### 1. Cryptographic Password Hashing (Security Update)
- **Current Limitation**: User passwords (e.g., in the `teacher_login` table) are currently stored as **plaintext**, which poses a severe security risk if the database is compromised.
- **Planned Solution**: Implement **salted password hashing** using robust cryptographic libraries such as `bcrypt` or `argon2` in Python. Passwords will never be stored directly; instead, only their cryptographic hashes will be saved and verified during authentication.

### 2. Migration to Object-Relational Mapping (ORM)
- **Planned Solution**: Replace raw SQL string queries with an ORM framework like **SQLAlchemy**. This will not only make the codebase cleaner and more object-oriented but will also natively protect the application against **SQL Injection (SQLi)** vulnerabilities through parameterized queries.

### 3. Transition to a Graphical User Interface (GUI)
- **Planned Solution**: Refactor the current terminal-based CLI into a modern Desktop Graphical User Interface using **PyQt6**, decoupling the backend logic from the presentation layer by implementing the **MVC (Model-View-Controller)** architecture pattern.