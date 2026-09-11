# SOLID Principles

SOLID is an acronym for five foundational design principles that promote modular, maintainable, understandable, and extensible software architecture and requirements decomposition.

---

## 1. Single Responsibility Principle (SRP)
* A module, class, feature, or function should have one, and only one, reason to change.
* Each architectural component encapsulates a single focused responsibility or business concern.

## 2. Open/Closed Principle (OCP)
* Software entities should be open for extension, but closed for modification.
* System capabilities should allow new behavior or providers to be added without altering existing, verified core logic.

## 3. Liskov Substitution Principle (LSP)
* Subtypes must be substitutable for their base types without altering the correctness of the program.
* Implementations of an interface or contract must honor the behavioral guarantees and constraints of the abstraction.

## 4. Interface Segregation Principle (ISP)
* Clients should not be forced to depend upon interfaces or contracts they do not use.
* Favor fine-grained, role-specific interfaces and discrete API endpoints over large, general-purpose monolithic interfaces.

## 5. Dependency Inversion Principle (DIP)
* High-level modules should not depend on low-level modules; both should depend on abstractions.
* Abstractions should not depend on details; details should depend on abstractions.
