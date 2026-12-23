# MicroEscrowTransactionSystem

# Micro Escrow Transaction System  |  Freelancer Task Tracker

**A MySQL-based database management system for managing freelance users, projects, contracts, milestones, subtasks, and transaction records.**

## 📌 About the Project

The **Micro Escrow Transaction System - Freelancer Task Tracker** is a relational database project developed using MySQL. It provides a structured approach to managing interactions between clients, freelancers, and administrators.

The system maintains freelancer profiles, project contracts, budgets, deadlines, milestone details, subtasks, and transaction records in a centralized database.

It demonstrates the practical implementation of DBMS concepts through database design, table relationships, constraints, SQL queries, and data manipulation.

## 🎯 Problem Statement

Managing freelance projects involves handling multiple clients, freelancers, contracts, deadlines, tasks, and payment records. Maintaining this information manually or in separate records can lead to:

- Difficulty managing client and freelancer information.
- Lack of organized freelancer profiles and pricing details.
- Problems tracking project contracts, budgets, and deadlines.
- Difficulty monitoring milestone and subtask completion.
- Disorganized transaction and payment records.
- Data duplication and inconsistency.
- Difficulty retrieving and analyzing project-related information.

### 💡 Problem Solved

This project provides a centralized relational database that organizes freelance management activities. It connects clients, freelancers, contracts, milestones, subtasks, and transactions through primary and foreign key relationships.

It improves data organization, consistency, information retrieval, and project record management.

## ✨ Key Features

### 1. User Management
- Maintains client, freelancer, and administrator records.
- Stores names, email addresses, and phone numbers.
- Separates user-specific information through related tables.

### 2. Freelancer Management
- Stores freelancer specializations and skills.
- Maintains professional experience.
- Records service costing and portfolio URLs.
- Maintains freelancer ratings.

### 3. Contract Management
- Connects clients with freelancers.
- Stores project descriptions and contract details.
- Maintains project budgets and durations.
- Records start and end dates.

### 4. Milestone Management
- Maintains milestones associated with contracts.
- Tracks ongoing and completed milestones.
- Records approval and verification status.
- Maintains milestone deadlines and amounts.
- Tracks total and completed subtasks.

### 5. Subtask Management
- Stores individual tasks under milestones.
- Maintains task descriptions.
- Tracks task completion status.

### 6. Transaction Management
- Maintains transaction records.
- Supports Online and NEFT transaction types.
- Stores transaction amounts and dates.
- Tracks completed and pending transactions.
- Links transactions with users, contracts, and milestones.

## 🏆 Key Advantages

- **Centralized Data Management:** All major freelance records are maintained in one database.
- **Reduced Data Redundancy:** Related information is organized into separate interconnected tables.
- **Data Integrity:** Primary keys, foreign keys, UNIQUE, CHECK, and NOT NULL constraints maintain data validity.
- **Efficient Data Retrieval:** JOINs and subqueries retrieve related information from multiple tables.
- **Project Monitoring:** Milestone and subtask records help track project progress.
- **Financial Record Management:** Contract budgets and transaction details are maintained systematically.
- **Freelancer Evaluation:** Experience, specialization, costing, portfolio, and ratings are stored for reference.
- **Easy Data Modification:** Records and table structures can be updated using SQL commands.
- **Referential Integrity:** Foreign key constraints maintain relationships between database entities.

## 🗄️ Database Structure

The database consists of **8 interconnected tables**.

| Table | Description |
|---|---|
| `users` | Stores common user information and roles. |
| `client` | Stores client-specific details. |
| `freelancer` | Stores freelancer profiles, skills, experience, costing, portfolio, and ratings. |
| `admin` | Stores administrator information. |
| `contract` | Maintains project agreements, budgets, and timelines. |
| `milestone` | Stores milestone details, amounts, and approval status. |
| `subtask` | Maintains individual task descriptions and completion status. |
| `transactions` | Stores payment methods, amounts, dates, and statuses. |

### Database Relationship Flow

```text
              USERS
                |
       -------------------
       |         |       |
     CLIENT  FREELANCER  ADMIN
       |         |
       |         |
       ----- CONTRACT
                |
            MILESTONE
                |
             SUBTASK

     TRANSACTIONS
       /    |    \
  CONTRACT USERS MILESTONE
```


## 📊 Query Processing & Analysis

The project includes SQL queries for:

- Retrieving records from all database tables.
- Displaying freelancer names and costing.
- Filtering completed transactions.
- Finding freelancers based on costing.
- Calculating maximum and minimum freelancer costing.
- Finding average freelancer ratings.
- Calculating total contract budgets.
- Counting users by role.
- Counting contracts associated with each client.
- Grouping freelancers based on experience and ratings.
- Retrieving related records using different JOIN operations.
- Finding the highest and second-highest freelancer costing using subqueries.
- Updating freelancer ratings and costing.
- Updating milestone and transaction statuses.
- Modifying database table structures.

## 🛠️ Technology Stack

| Technology | Usage |
|---|---|
| MySQL | Relational Database Management System |
| SQL | Database creation, insertion, modification, and querying |
| MySQL Workbench | Database execution and management |

**Project Domain:** Database Management System (DBMS)

**Project Type:** Relational Database Design and Implementation

## 📂 Project Structure

```text
Freelancer-Task-Tracker/
│
├── Tablecreation.sql
│   └── Creates database and all tables
│
├── MultipleDataInsertion.sql
│   └── Inserts sample records into tables
│
├── QueryProcessing.sql
│   └── Contains SQL queries and operations
│
└── README.md
    └── Project documentation
```

## 🚀 How to Run the Project

1. Install MySQL and open MySQL Workbench.
2. Clone or download this repository.
3. Open `Tablecreation.sql` and execute it.
4. Open `MultipleDataInsertion.sql` and execute it.
5. Open `QueryProcessing.sql` and execute the required queries.
6. Verify the records using SELECT statements.

### Clone Repository

```bash
git clone https://github.com/your-username/your-repository-name.git
```

## 🔮 Future Scope

- User authentication and role-based access control.
- Actual escrow fund management and secure payment integration.
- Automated milestone-based payment release.
- Project progress dashboards.
- Deadline notifications and reminders.
- Freelancer recommendation based on skills and ratings.
- Dispute management.
- Project reviews and feedback.
- Financial reports and analytics.
- Web or mobile application integration.

## 📚 Learning Outcomes

- Relational database design.
- Table creation and relationship management.
- Primary and foreign key implementation.
- Database constraints and validation.
- SQL joins and subqueries.
- Aggregate functions and grouping.
- Data insertion, updating, and deletion.
- Database schema modification.
- Referential integrity.
- Practical application of DBMS concepts.

## 👨‍💻 Project Information

| Detail | Information |
|---|---|
| Project Name | Freelancer Task Tracker – Micro Escrow Transaction System |
| Database Name | `freelancer_task_tracker` |
| Database | MySQL |
| Language | SQL |
| Tables | 8 |
| Domain | DBMS |

---

**Keywords:** Freelancer Management System, Micro Escrow Transaction System, MySQL, SQL, DBMS, Relational Database, Database Design, Client Management, Freelancer Profiles, Contract Management, Milestone Tracking, Subtask Management, Transaction Management, Data Integrity, Foreign Keys, SQL Joins, Subqueries, Aggregate Functions, Database Administration.
