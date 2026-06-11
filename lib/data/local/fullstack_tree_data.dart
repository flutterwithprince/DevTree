const fullStackTree = {
  "id": "fullstack_001",
  "title": "Full Stack Developer",
  "description": "Complete roadmap to become a modern Full Stack Developer.",
  "category": "Web Development",
  "estimatedDuration": "8 Months",
  "rootNode": {
    "id": "root_fullstack",
    "title": "Full Stack Developer",
    "description": "Master Frontend & Backend Development",
    "difficulty": "Beginner",
    "estimatedTime": "8 Months",
    "status": "unlocked",
    "resources": ["MDN Web Docs", "JavaScript Info"],
    "children": [
      {
        "id": "frontend",
        "title": "Frontend Development",
        "description": "Build Modern User Interfaces",
        "difficulty": "Beginner",
        "estimatedTime": "2 Months",
        "status": "completed",
        "resources": ["MDN", "Frontend Masters"],
        "children": [
          {
            "id": "html",
            "title": "HTML",
            "description": "Structure Web Pages",
            "difficulty": "Beginner",
            "estimatedTime": "1 Week",
            "status": "completed",
            "resources": ["MDN HTML"],
            "children": []
          },
          {
            "id": "css",
            "title": "CSS",
            "description": "Design Beautiful Interfaces",
            "difficulty": "Beginner",
            "estimatedTime": "2 Weeks",
            "status": "completed",
            "resources": ["MDN CSS"],
            "children": []
          },
          {
            "id": "javascript",
            "title": "JavaScript",
            "description": "Interactive Web Development",
            "difficulty": "Intermediate",
            "estimatedTime": "3 Weeks",
            "status": "unlocked",
            "resources": ["JavaScript.info"],
            "children": []
          },
          {
            "id": "react",
            "title": "React",
            "description": "Frontend Framework",
            "difficulty": "Intermediate",
            "estimatedTime": "1 Month",
            "status": "locked",
            "resources": ["React Docs"],
            "children": []
          }
        ]
      },
      {
        "id": "backend",
        "title": "Backend Development",
        "description": "APIs & Business Logic",
        "difficulty": "Intermediate",
        "estimatedTime": "2 Months",
        "status": "unlocked",
        "resources": ["NodeJS", "ExpressJS"],
        "children": [
          {
            "id": "nodejs",
            "title": "Node.js",
            "description": "Server Runtime",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Weeks",
            "status": "unlocked",
            "resources": ["Node Docs"],
            "children": []
          },
          {
            "id": "express",
            "title": "Express",
            "description": "Backend Framework",
            "difficulty": "Intermediate",
            "estimatedTime": "1 Week",
            "status": "locked",
            "resources": ["Express Docs"],
            "children": []
          },
          {
            "id": "rest_api",
            "title": "REST APIs",
            "description": "API Development",
            "difficulty": "Intermediate",
            "estimatedTime": "1 Week",
            "status": "locked",
            "resources": ["REST Guide"],
            "children": []
          }
        ]
      },
      {
        "id": "database",
        "title": "Databases",
        "description": "Store & Manage Data",
        "difficulty": "Intermediate",
        "estimatedTime": "1 Month",
        "status": "locked",
        "resources": ["MongoDB", "PostgreSQL"],
        "children": [
          {
            "id": "mongodb",
            "title": "MongoDB",
            "description": "NoSQL Database",
            "difficulty": "Intermediate",
            "estimatedTime": "1 Week",
            "status": "locked",
            "resources": ["MongoDB Docs"],
            "children": []
          },
          {
            "id": "postgres",
            "title": "PostgreSQL",
            "description": "Relational Database",
            "difficulty": "Intermediate",
            "estimatedTime": "1 Week",
            "status": "locked",
            "resources": ["PostgreSQL Docs"],
            "children": []
          }
        ]
      }
    ]
  }
};
