const pythonTree = {
  "id": "python_001",
  "title": "Python Developer",
  "description": "Complete roadmap to become a professional Python Developer.",
  "category": "Programming",
  "estimatedDuration": "5 Months",
  "rootNode": {
    "id": "root_python",
    "title": "Python Developer",
    "description": "Master Python Development",
    "difficulty": "Beginner",
    "estimatedTime": "5 Months",
    "status": "unlocked",
    "resources": ["python.org", "Python Documentation"],
    "children": [
      {
        "id": "python_basics",
        "title": "Python Basics",
        "description": "Learn Python Fundamentals",
        "difficulty": "Beginner",
        "estimatedTime": "2 Weeks",
        "status": "completed",
        "resources": ["Python Docs", "W3Schools"],
        "children": [
          {
            "id": "syntax",
            "title": "Syntax",
            "description": "Basic Syntax",
            "difficulty": "Beginner",
            "estimatedTime": "2 Days",
            "status": "completed",
            "resources": ["Python Docs"],
            "children": []
          },
          {
            "id": "functions",
            "title": "Functions",
            "description": "Functions & Arguments",
            "difficulty": "Beginner",
            "estimatedTime": "3 Days",
            "status": "completed",
            "resources": ["Python Docs"],
            "children": []
          },
          {
            "id": "oop_python",
            "title": "OOP",
            "description": "Object Oriented Programming",
            "difficulty": "Intermediate",
            "estimatedTime": "5 Days",
            "status": "unlocked",
            "resources": ["OOP Guide"],
            "children": []
          }
        ]
      },
      {
        "id": "advanced_python",
        "title": "Advanced Python",
        "description": "Intermediate Concepts",
        "difficulty": "Intermediate",
        "estimatedTime": "3 Weeks",
        "status": "unlocked",
        "resources": ["Real Python"],
        "children": [
          {
            "id": "decorators",
            "title": "Decorators",
            "description": "Master Decorators",
            "difficulty": "Intermediate",
            "estimatedTime": "3 Days",
            "status": "locked",
            "resources": ["Decorator Guide"],
            "children": []
          },
          {
            "id": "generators",
            "title": "Generators",
            "description": "Yield & Generators",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Days",
            "status": "locked",
            "resources": ["Generator Docs"],
            "children": []
          }
        ]
      },
      {
        "id": "backend_python",
        "title": "Backend Development",
        "description": "Build APIs & Servers",
        "difficulty": "Intermediate",
        "estimatedTime": "1 Month",
        "status": "locked",
        "resources": ["FastAPI", "Django"],
        "children": [
          {
            "id": "django",
            "title": "Django",
            "description": "Web Development Framework",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Weeks",
            "status": "locked",
            "resources": ["Django Docs"],
            "children": []
          },
          {
            "id": "fastapi",
            "title": "FastAPI",
            "description": "Modern Python APIs",
            "difficulty": "Intermediate",
            "estimatedTime": "1 Week",
            "status": "locked",
            "resources": ["FastAPI Docs"],
            "children": []
          }
        ]
      }
    ]
  }
};
