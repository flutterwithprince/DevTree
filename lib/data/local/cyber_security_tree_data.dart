const cyberSecurityTree = {
  "id": "cyber_001",
  "title": "Cyber Security Engineer",
  "description": "Professional roadmap for Cyber Security Engineers.",
  "category": "Cyber Security",
  "estimatedDuration": "10 Months",
  "rootNode": {
    "id": "root_cyber",
    "title": "Cyber Security Engineer",
    "description": "Master Security Fundamentals",
    "difficulty": "Beginner",
    "estimatedTime": "10 Months",
    "status": "unlocked",
    "resources": ["OWASP", "TryHackMe"],
    "children": [
      {
        "id": "networking",
        "title": "Networking",
        "description": "Understand Computer Networks",
        "difficulty": "Beginner",
        "estimatedTime": "1 Month",
        "status": "completed",
        "resources": ["Cisco Networking"],
        "children": [
          {
            "id": "tcp_ip",
            "title": "TCP/IP",
            "description": "Network Protocols",
            "difficulty": "Beginner",
            "estimatedTime": "1 Week",
            "status": "completed",
            "resources": ["Cisco"],
            "children": []
          },
          {
            "id": "dns",
            "title": "DNS",
            "description": "Domain Name System",
            "difficulty": "Beginner",
            "estimatedTime": "3 Days",
            "status": "completed",
            "resources": ["Cloudflare Learning"],
            "children": []
          }
        ]
      },
      {
        "id": "security_fundamentals",
        "title": "Security Fundamentals",
        "description": "Core Security Concepts",
        "difficulty": "Intermediate",
        "estimatedTime": "2 Months",
        "status": "unlocked",
        "resources": ["CompTIA Security+"],
        "children": [
          {
            "id": "cryptography",
            "title": "Cryptography",
            "description": "Encryption & Hashing",
            "difficulty": "Intermediate",
            "estimatedTime": "2 Weeks",
            "status": "unlocked",
            "resources": ["Cryptography Guide"],
            "children": []
          },
          {
            "id": "authentication",
            "title": "Authentication",
            "description": "Identity Management",
            "difficulty": "Intermediate",
            "estimatedTime": "1 Week",
            "status": "locked",
            "resources": ["OWASP"],
            "children": []
          }
        ]
      },
      {
        "id": "ethical_hacking",
        "title": "Ethical Hacking",
        "description": "Penetration Testing",
        "difficulty": "Advanced",
        "estimatedTime": "3 Months",
        "status": "locked",
        "resources": ["HackTheBox", "Kali Linux"],
        "children": [
          {
            "id": "web_security",
            "title": "Web Security",
            "description": "OWASP Top 10",
            "difficulty": "Advanced",
            "estimatedTime": "3 Weeks",
            "status": "locked",
            "resources": ["OWASP"],
            "children": []
          },
          {
            "id": "penetration_testing",
            "title": "Penetration Testing",
            "description": "Security Assessment",
            "difficulty": "Advanced",
            "estimatedTime": "1 Month",
            "status": "locked",
            "resources": ["TryHackMe"],
            "children": []
          }
        ]
      }
    ]
  }
};
