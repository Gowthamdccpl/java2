# Simple Java Project

This is a minimal Java project created for demonstration. It uses Maven for build and dependency management.

Project layout:

- `src/main/java` - application source
- `src/test/java` - unit tests
- `pom.xml` - Maven build file
- `DEPENDENCIES.txt` - lists required tools/dependencies

How to build and run (Windows PowerShell):

1. Build and run tests (requires Maven):

```
cd 'C:\Users\Gowtham Kumar\Desktop\java'
mvn clean test
```

2. Run the application using Maven:

```
cd 'C:\Users\Gowtham Kumar\Desktop\java'
mvn -q compile exec:java -Dexec.mainClass="com.example.App"
```

Fallback without Maven (requires JDK):

```
cd 'C:\Users\Gowtham Kumar\Desktop\java'
javac -d out src/main/java/com/example/App.java
java -cp out com.example.App
```

If you need help installing JDK or Maven, tell me which OS you are on and I can provide steps.
