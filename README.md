# Queuekidar 🏥
### AI-Powered Hospital Reception & Queue Management Platform

**Queuekidar** is a Salesforce-powered healthcare platform designed to modernize hospital reception, appointment management and patient queue operations using AI-driven automation.

The project combines **Salesforce Agentforce, Apex and declarative automation** to create an intelligent receptionist that understands patient requests and coordinates validated Salesforce operations.

> 🚧 **Project Status: In Development** — Building the Reception Agent and preparing the Salesforce backend.

## 🎯 Project Vision

Reduce manual reception workload and improve the patient experience through an intelligent, conversational hospital assistant.

## ✨ Planned Capabilities

- **AI Receptionist:** Conversational patient assistance using Salesforce Agentforce.
- **Patient Registration:** Collect and manage visitor information.
- **Doctor & Department Discovery:** Help patients find relevant hospital services.
- **Appointment Management:** Appointment availability, booking, modification and cancellation.
- **Queue Management:** Ticket creation, queue status and waiting-time information.
- **Operational Intelligence:** Queue bottleneck detection, counter recommendations and operational summaries.

*Features will be marked complete as they are implemented and tested.*

## 🏗️ Architecture

```text
       Queuekidar Care Website
                 |
                 v
       Agentforce Reception Agent
                 |
                 v
       Salesforce Apex / Flows
                 |
                 v
        Salesforce Data Layer
                 |
          +------+------+
          |             |
          v             v
    Appointments    Queue Engine
          |             |
          +------+------+
                 |
                 v
       Hospital Operations
```

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Salesforce Agentforce | AI-powered receptionist |
| Apex | Backend business logic |
| Salesforce Flows | Declarative automation |
| Custom Objects | Healthcare data management |
| SOQL | Salesforce data queries |
| Lightning Web Components | Salesforce user interface |
| Embedded Messaging | Website-agent communication |
| Git & GitHub | Version control and collaboration |

## 📁 Repository Structure

```text
Queuekidar/
├── docs/
│   └── ai/
│       ├── receptionist-agent.md
│       ├── agent-instructions.md
│       ├── conversation-flows.md
│       ├── action-contracts.md
│       └── guardrails-and-permissions.md
├── README.md
└── [Salesforce and frontend implementation]
```

*The repository structure will expand as implementation progresses.*

## 🔐 Design Principles

- AI recommends and coordinates; Salesforce validates and executes.
- Business rules must be enforced by Salesforce.
- Appointment availability must never be fabricated.
- Patient information must be handled with appropriate access controls.
- Actions should be traceable and testable.

## 🚀 Development Roadmap

- [x] Project vision and architecture planning
- [x] AI receptionist specifications
- [x] Agent instructions and conversation flows
- [x] Action contracts and security guidelines
- [x] Initial Agentforce Reception Agent creation
- [ ] Complete Reception Agent configuration and testing
- [ ] Implement Salesforce data model
- [ ] Develop appointment management actions
- [ ] Implement queue-management engine
- [ ] Build Queuekidar Care website
- [ ] Integrate website with Agentforce
- [ ] End-to-end testing and demonstration

## 👨‍💻 Project Focus

A practical Salesforce development project exploring Agentforce, Apex, Flows, CRM data modelling and AI-driven business automation in the healthcare domain.

**Built as a hands-on Salesforce Platform Development portfolio project.**
