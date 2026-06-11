const flutterTree = {
  "id": "flutter_001",
  "title": "Flutter Developer",
  "description": "Complete roadmap to become a professional Flutter Developer.",
  "category": "Mobile Development",
  "estimatedDuration": "6 Months",
  "rootNode": {
    "id": "root_flutter",
    "title": "Flutter Developer",
    "description": "Master Flutter Development",
    "difficulty": "Beginner",
    "estimatedTime": "6 Months",
    "status": "unlocked",
    "resources": ["Flutter Documentation", "Flutter YouTube"],
    "children": [
      {
        "id": "dart",
        "title": "Dart",
        "description": "Learn Dart Programming",
        "difficulty": "Beginner",
        "estimatedTime": "2 Weeks",
        "status": "completed",
        "resources": ["dart.dev", "Dart Course"],
        "children": [
          {
            "id": "variables",
            "title": "Variables",
            "description": "Variables and Data Types",
            "difficulty": "Beginner",
            "estimatedTime": "2 Days",
            "status": "completed",
            "resources": ["Dart Docs"],
            "children": []
          },
          {
            "id": "oop",
            "title": "OOP",
            "description": "Object Oriented Programming",
            "difficulty": "Intermediate",
            "estimatedTime": "5 Days",
            "status": "completed",
            "resources": ["OOP Tutorial"],
            "children": []
          },
          {
            "id": "async",
            "title": "Async",
            "description": "Future & Streams",
            "difficulty": "Intermediate",
            "estimatedTime": "3 Days",
            "status": "unlocked",
            "resources": ["Async Guide"],
            "children": []
          }
        ]
      },
      {
        "id": "flutter_basics",
        "title": "Flutter Basics",
        "description": "Widgets & Layouts",
        "difficulty": "Beginner",
        "estimatedTime": "3 Weeks",
        "status": "unlocked",
        "resources": ["Flutter Docs"],
        "children": [
          {
            "id": "widgets",
            "title": "Widgets",
            "description": "Learn Flutter Widgets",
            "difficulty": "Beginner",
            "estimatedTime": "4 Days",
            "status": "unlocked",
            "resources": ["Flutter Widgets"],
            "children": []
          },
          {
            "id": "layouts",
            "title": "Layouts",
            "description": "Row Column Stack",
            "difficulty": "Beginner",
            "estimatedTime": "3 Days",
            "status": "locked",
            "resources": ["Layouts Guide"],
            "children": []
          },
          {
            "id": "navigation",
            "title": "Navigation",
            "description": "Routes Navigation",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Days",
            "status": "locked",
            "resources": ["Navigator Docs"],
            "children": []
          }
        ]
      },
      {
        "id": "state_management",
        "title": "State Management",
        "description": "Manage Application State",
        "difficulty": "Intermediate",
        "estimatedTime": "2 Weeks",
        "status": "locked",
        "resources": ["GetX"],
        "children": [
          {
            "id": "getx",
            "title": "GetX",
            "description": "GetX State Management",
            "difficulty": "Intermediate",
            "estimatedTime": "5 Days",
            "status": "locked",
            "resources": ["GetX Docs"],
            "children": []
          },
          {
            "id": "provider",
            "title": "Provider",
            "description": "Provider Package",
            "difficulty": "Intermediate",
            "estimatedTime": "3 Days",
            "status": "locked",
            "resources": ["Provider Docs"],
            "children": []
          },
          {
            "id": "bloc",
            "title": "Bloc",
            "description": "Bloc Pattern",
            "difficulty": "Advanced",
            "estimatedTime": "5 Days",
            "status": "locked",
            "resources": ["Bloc Docs"],
            "children": []
          }
        ]
      }
    ]
  }
};
