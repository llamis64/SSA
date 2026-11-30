# Smart Academic Assistant (SSA)

An integrated digital platform designed to enhance time management, academic scheduling, and communication between students, teachers, and administrators using **Artificial Intelligence (Genetic Algorithms)**.

## Key Features

* **AI-Powered Smart Scheduling (Genetic Algorithms):** Automatically generates conflict-free, balanced schedules for both teachers and students while respecting availability constraints, preferred study/rest days, and minimizing campus days.
* **Student Portal (Flutter App):** Course registration with automatic prerequisite verification, AI schedule generation, assignment tracking and submission, personal summaries/notes management, and real-time notifications.
* **Teacher Portal (Flutter App):** AI master schedule generation, course and study material management, assignment creation, classroom allocation, and instant student alerts.
* **Admin Dashboard (Web):** Centralized control panel to manage user accounts (students & teachers), courses, class allocations, job positions, and master schedules.

## Tech Stack & Architecture

* **Mobile Frontend:** Flutter (Dart) for cross-platform Android and iOS support.
* **Backend & Admin Web Dashboard:** PHP (Laravel) providing RESTful APIs and web management interfaces.
* **AI & Optimization Engine:** Python using `PyGAD` (Genetic Algorithms) for master and student timetable optimization.
* **Database:** MySQL relational database (`std_smartassistance (1).sql`).

## Repository Structure

* `flutter-app/` — Cross-platform mobile application source code.
* `backend-laravel/` — Laravel backend APIs and Admin Web Dashboard.
* `1_Master_Schedule_Generation.ipynb` — Jupyter Notebook for AI scheduling experiments and prototyping.
* `genetic_algorithm_schedulerPYGAD.py` — Core Python Genetic Algorithm scheduler for teachers and students.
* `std_smartassistance (1).sql` — MySQL database schema and initial data.
* `SAA_updated.pdf` — Full system documentation, UML/ER diagrams, and evaluation results.

---

## نبذة عن المشروع (العربية)

تطبيق **المساعد الأكاديمي الذكي (Smart Academic Assistant)** هو حل رقمي متكامل لتنظيم الوقت وإدارة الجداول الدراسية وتسهيل التواصل بين الطلاب وأعضاء هيئة التدريس والإدارة باستخدام **الخوارزميات الجينية (Genetic Algorithms)** لإنتاج جداول دراسية متوازنة وخالية من التعارضات.

### أبرز المميزات:
* **الجدولة الذكية بالذكاء الاصطناعي:** توليد جداول خالية من التعارض لأعضاء هيئة التدريس والطلاب مع مراعاة الأوقات المفضلة وتقليل أيام الدوام.
* **تطبيق الجوال (للطلاب والمعلمين):** تسجيل المقررات مع التحقق التلقائي من المتطلبات السابقة، إدارة الواجبات والملخصات، وإرسال واستقبال الإشعارات الفورية.
* **لوحة تحكم الإدارة (Web Dashboard):** إدارة حسابات الطلاب والمعلمين، المقررات، القاعات الدراسية، والجداول العامة.
