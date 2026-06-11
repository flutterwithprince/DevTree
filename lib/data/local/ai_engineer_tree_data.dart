const aiEngineerTree = {
  "id": "ai_001",
  "title": "AI Engineer",
  "description": "Roadmap for Artificial Intelligence Engineers.",
  "category": "Artificial Intelligence",
  "estimatedDuration": "8 Months",
  "rootNode": {
    "id": "root_ai",
    "title": "AI Engineer",
    "description": "Become an AI Engineer",
    "difficulty": "Beginner",
    "estimatedTime": "8 Months",
    "status": "unlocked",
    "resources": ["OpenAI", "DeepLearning.ai"],
    "children": [
      {
        "id": "math",
        "title": "Mathematics",
        "description": "Core Math Foundations",
        "difficulty": "Beginner",
        "estimatedTime": "1 Month",
        "status": "completed",
        "resources": ["Khan Academy"],
        "children": [
          {
            "id": "linear_algebra",
            "title": "Linear Algebra",
            "description": "Vectors & Matrices",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Weeks",
            "status": "completed",
            "resources": ["MIT OCW"],
            "children": []
          },
          {
            "id": "statistics",
            "title": "Statistics",
            "description": "Probability & Statistics",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Weeks",
            "status": "completed",
            "resources": ["Statistics Course"],
            "children": []
          }
        ]
      },
      {
        "id": "machine_learning",
        "title": "Machine Learning",
        "description": "Core ML Concepts",
        "difficulty": "Intermediate",
        "estimatedTime": "2 Months",
        "status": "unlocked",
        "resources": ["Andrew Ng Course"],
        "children": [
          {
            "id": "supervised",
            "title": "Supervised Learning",
            "description": "Regression & Classification",
            "difficulty": "Intermediate",
            "estimatedTime": "3 Weeks",
            "status": "unlocked",
            "resources": ["ML Course"],
            "children": []
          },
          {
            "id": "unsupervised",
            "title": "Unsupervised Learning",
            "description": "Clustering & Dimensionality",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Weeks",
            "status": "locked",
            "resources": ["ML Docs"],
            "children": []
          }
        ]
      },
      {
        "id": "deep_learning",
        "title": "Deep Learning",
        "description": "Neural Networks",
        "difficulty": "Advanced",
        "estimatedTime": "2 Months",
        "status": "locked",
        "resources": ["TensorFlow", "PyTorch"],
        "children": [
          {
            "id": "cnn",
            "title": "CNN",
            "description": "Computer Vision",
            "difficulty": "Advanced",
            "estimatedTime": "2 Weeks",
            "status": "locked",
            "resources": ["TensorFlow"],
            "children": []
          },
          {
            "id": "llm",
            "title": "Large Language Models",
            "description": "GPT & Generative AI",
            "difficulty": "Advanced",
            "estimatedTime": "1 Month",
            "status": "locked",
            "resources": ["OpenAI"],
            "children": []
          }
        ]
      }
    ]
  }
};
