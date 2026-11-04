import Foundation

/// High-frequency English proper nouns, technology brands, and terms
/// that users frequently type using Pinyin input.
public enum EnglishVocabulary {
    private static let terms: [String] = [
        // Operating Systems & Platforms
        "Android", "iOS", "macOS", "iPadOS", "watchOS", "tvOS", "Windows", "Linux",
        "Ubuntu", "Debian", "CentOS", "Fedora", "Arch", "RedHat", "FreeBSD", "ChromeOS", "Unix",
        // Companies & Brands
        "Google", "Apple", "Microsoft", "Amazon", "Meta", "Facebook", "Instagram",
        "Twitter", "Tesla", "NVIDIA", "Intel", "AMD", "Qualcomm", "Sony", "Samsung",
        "Huawei", "Xiaomi", "Tencent", "Alibaba", "Baidu", "ByteDance", "TikTok",
        "Netflix", "Spotify", "Uber", "Airbnb", "OpenAI", "DeepMind", "Anthropic",
        "Adobe", "Oracle", "Cisco", "IBM", "Dell", "HP", "Lenovo", "ThinkPad", "ASUS",
        "Logitech", "Nintendo", "Blizzard", "Valve", "Epic", "Sony", "Starlink",
        // Devices & Hardware
        "iPhone", "iPad", "Mac", "MacBook", "iMac", "MacMini", "MacStudio", "AirPods",
        "AppleWatch", "Pixel", "Galaxy", "Surface", "PlayStation", "Xbox", "Switch",
        "RTX", "GTX", "Radeon", "GeForce", "Core", "Ryzen", "Snapdragon",
        "CPU", "GPU", "NPU", "SSD", "RAM", "ROM", "USB", "TypeC", "HDMI", "OLED", "LCD",
        // Software & Tools
        "Chrome", "Safari", "Edge", "Firefox", "Brave", "Opera", "VSCode", "Xcode",
        "IntelliJ", "PyCharm", "WebStorm", "AndroidStudio", "Docker", "Kubernetes",
        "Git", "GitHub", "GitLab", "Postman", "Figma", "Notion", "Slack", "Discord",
        "Telegram", "WhatsApp", "WeChat", "Zhihu", "Bilibili", "Weibo", "Taobao",
        "Teams", "Zoom", "Word", "Excel", "PowerPoint", "Photoshop", "Premiere",
        "Illustrator", "AfterEffects", "Blender", "Maya", "Unity", "Unreal", "Godot",
        // Programming Languages & Frameworks
        "Python", "Java", "JavaScript", "TypeScript", "Swift", "SwiftUI", "ObjectiveC",
        "Rust", "Golang", "Kotlin", "PHP", "HTML", "CSS", "SQL", "Ruby", "Lua", "Dart",
        "Flutter", "React", "ReactNative", "Vue", "Angular", "NextJS", "NodeJS", "Express",
        "Spring", "SpringBoot", "Django", "Flask", "FastAPI", "Tailwind", "Bootstrap",
        "TensorFlow", "PyTorch", "Keras", "OpenCV", "NumPy", "Pandas", "Redis", "MySQL",
        "PostgreSQL", "MongoDB", "SQLite", "Kafka", "RabbitMQ", "Nginx", "Apache",
        // AI & Emerging Tech
        "ChatGPT", "Claude", "Gemini", "Copilot", "Midjourney", "Sora", "GPT", "LLM",
        "Transformer", "BERT", "DeepSeek", "LoRA", "Prompt", "Agent",
        // Games
        "StarCraft", "Warcraft", "Diablo", "Overwatch", "Hearthstone", "Minecraft",
        "Dota", "LeagueOfLegends", "Valorant", "Cyberpunk", "Genshin", "Zelda", "Mario", "Apex",
        // Common Acronyms & Short Words
        "App", "API", "SDK", "ID", "URL", "IP", "DNS", "HTTP", "HTTPS", "JSON", "YAML",
        "XML", "PDF", "PNG", "JPG", "SVG", "GIF", "VIP", "CEO", "CTO", "WiFi", "Bluetooth",
        "Hello", "World", "Email", "Online", "Offline", "Pro", "Max", "Ultra", "Mini", "Plus"
    ]

    private static let lookupTable: [String: String] = {
        var map = [String: String]()
        for term in terms {
            map[term.lowercased()] = term
        }
        return map
    }()

    public static func lookup(_ input: String) -> String? {
        lookupTable[input.lowercased()]
    }
}
