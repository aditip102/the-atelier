\# The Atelier



\### Where Creativity Meets Couture



The Atelier is a Parisian-inspired virtual fashion design studio that brings fashion, creativity and technology together in an interactive web application.



\## Features



\- \*\*Design Studio\*\* — Create and customise virtual garments.

\- \*\*Collections\*\* — Organise fashion designs into collections.

\- \*\*Colour Lab\*\* — Explore colours and create palettes.

\- \*\*Fabric Archive\*\* — Discover different fabrics and textures.

\- \*\*Daily Muse\*\* — Explore creative fashion challenges.

\- \*\*Moodboard\*\* — Develop visual inspiration boards.

\- \*\*Runway\*\* — Showcase saved fashion designs.

\- \*\*Sketchbook\*\* — Explore and develop creative sketches.

\- \*\*Home\*\* — Discover the virtual atelier.



\## Technology Stack



| Layer | Technology |

|---|---|

| Frontend | HTML, CSS, JavaScript |

| Backend | Java 21, Jakarta Servlets |

| View Engine | JSP, JSTL |

| Database | MySQL |

| Database Connectivity | JDBC |

| Architecture | MVC and DAO |

| Build Tool | Maven |

| Application Server | Apache Tomcat 11 |

| IDE | IntelliJ IDEA |



\## Project Structure



```

The Atelier/

├── src/

│   └── main/

│       ├── java/com/atelier/

│       │   ├── controller/

│       │   ├── dao/

│       │   ├── model/

│       │   ├── service/

│       │   └── util/

│       └── webapp/

│           ├── assets/

│           └── WEB-INF/views/

├── schema.sql

├── pom.xml

├── .gitignore

└── README.md

```



\## Getting Started



\### Prerequisites



\- Java JDK 21

\- Apache Maven

\- MySQL 8.4

\- Apache Tomcat 11



\### Database Setup



Import `schema.sql` into your local MySQL server.



Configure the following environment variables before starting Tomcat:



\- `ATELIER\_DB\_USER`

\- `ATELIER\_DB\_PASSWORD`



\### Build and Run



Build the application using:



```bash

mvn clean package

```



Copy `target/the-atelier.war` into the Apache Tomcat `webapps` directory and start Tomcat.



Open the application at:



`http://localhost:8080/the-atelier/home`



\## Project Status



The application currently runs locally. Design creation and MySQL persistence have been tested. Additional module testing and cloud deployment are planned.



\## Future Enhancements



\- User authentication

\- Personal fashion portfolios

\- Cloud deployment

\- Advanced garment customisation

\- Collection sharing

\- Enhanced responsive design



\## Developer



Developed by Aditi as a creative full-stack Java project combining fashion design and software development.



\---



\*Imagine. Design. Create.\*

