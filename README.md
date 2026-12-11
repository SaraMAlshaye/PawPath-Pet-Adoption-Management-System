# PawPath — Pet Adoption Management System

A MySQL database project designed to organize the operations of five animal shelters across Riyadh, Jeddah, Dammam, Abha, and Buraydah.

PawPath brings shelter staff, animals, adopters, adoption applications, completed adoptions, follow-up visits, medical records, and vaccination schedules into one relational database.

## Project scope

This repository contains the SQL implementation and the group's final presentation. It is a database-management project; it does not include a web or mobile application.

## Database features

- 10 related tables covering shelters, employees, animal types, animals, adopters, adoption applications, adoptions, follow-ups, medical records, and vaccinations.
- Primary and foreign keys, with UNIQUE and CHECK constraints.
- Referential actions including ON UPDATE CASCADE, ON DELETE RESTRICT, and ON DELETE SET NULL.
- Transactions demonstrating COMMIT and ROLLBACK.
- Two triggers: one prevents an adoption unless its application is approved; the other updates the animal's status after an adoption is recorded.
- Indexes for vaccine-name and diagnosis searches, with EXPLAIN comparisons.
- Two views for animal medical history and vaccination schedules.

## Repository structure

```text
PawPath/
├── sql/
│   └── PawPath_Complete.sql
├── presentation/
│   └── PawPath_Final_Presentation.pptx
└── README.md
```

## Requirements

- MySQL 8.0 (the project presentation records testing on MySQL 8.0.46).
- A MySQL client such as MySQL Workbench.

## Run the SQL script

1. Open `sql/PawPath_Complete.sql` in your MySQL client.
2. Review the script before execution, especially its DROP TABLE statements near the beginning.
3. Run it in a clean project database environment.
4. Verify that the tables, sample data, triggers, indexes, and views have been created.

> **Important:** The script drops the existing Employees and Shelters tables before recreating them. It is not a complete repeatable reset script for an already-populated PawPath database. Back up any data you need and use a clean database environment before running it.

## Team

Group project prepared by five students at Shaqra University:

- Sara Aldayel
- Mashael Almojally
- Sara Alshaye
- Bushra Saleh
- Lojain Saad

The presentation identifies Sara Alshaye's assigned section as Adopters and Adoption_Applications. The remaining sections were distributed among the other team members. Please retain the group attribution when sharing or presenting this project.

## Documentation

The final presentation covers the EERD, relational mapping, architecture, MySQL implementation, constraints, cascade behavior, transactions, triggers, indexes, views, and example query outputs.

## Limitations

- Sample records are demonstration data.
- This repository contains the database script and presentation, not a deployed application or live shelter service.
- The centralized multi-shelter setup is the proposed project design, not evidence of a production deployment.
