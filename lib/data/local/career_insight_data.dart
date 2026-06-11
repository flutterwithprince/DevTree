import 'package:devtree_ai/models/career_insight_model.dart';

class CareerInsightsData {
  CareerInsightsData._();

  static final Map<String, CareerInsightModel> insights = {
    "Flutter Developer": CareerInsightModel(
      title: "Flutter Developer",
      juniorSalary: "\$8K - \$15K",
      midSalary: "\$18K - \$35K",
      seniorSalary: "\$40K - \$90K",
      marketDemand: "88%",
      futureGrowth: "92%",
      companies: [
        "Google",
        "BMW",
        "Alibaba",
        "eBay",
        "Tencent",
      ],
    ),
    "Python Developer": CareerInsightModel(
      title: "Python Developer",
      juniorSalary: "\$10K - \$18K",
      midSalary: "\$25K - \$45K",
      seniorSalary: "\$50K - \$120K",
      marketDemand: "90%",
      futureGrowth: "95%",
      companies: [
        "Netflix",
        "Spotify",
        "Dropbox",
        "Instagram",
        "Reddit",
      ],
    ),
    "AI Engineer": CareerInsightModel(
      title: "AI Engineer",
      juniorSalary: "\$20K - \$35K",
      midSalary: "\$45K - \$90K",
      seniorSalary: "\$100K - \$250K",
      marketDemand: "96%",
      futureGrowth: "99%",
      companies: [
        "OpenAI",
        "Google DeepMind",
        "Anthropic",
        "NVIDIA",
        "Meta",
      ],
    ),
    "Full Stack Developer": CareerInsightModel(
      title: "Full Stack Developer",
      juniorSalary: "\$12K - \$20K",
      midSalary: "\$28K - \$55K",
      seniorSalary: "\$65K - \$150K",
      marketDemand: "91%",
      futureGrowth: "90%",
      companies: [
        "Amazon",
        "Microsoft",
        "Stripe",
        "Shopify",
        "Airbnb",
      ],
    ),
    "Cyber Security Engineer": CareerInsightModel(
      title: "Cyber Security Engineer",
      juniorSalary: "\$15K - \$28K",
      midSalary: "\$40K - \$80K",
      seniorSalary: "\$90K - \$180K",
      marketDemand: "97%",
      futureGrowth: "96%",
      companies: [
        "CrowdStrike",
        "Cisco",
        "Palo Alto",
        "Cloudflare",
        "IBM",
      ],
    ),
  };

  static CareerInsightModel? getInsight(
    String career,
  ) {
    return insights[career];
  }
}
