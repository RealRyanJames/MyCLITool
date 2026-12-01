import Foundation

class Init {
    
    let name: String
    
    init() {
        
        self.name = "Hello And Welcome"        
    }
    
    func get() -> String {
    
        return upper(name: self.name)
    }
}

protocol SendUI {
    
    func SetColor() -> Int
    func setY() -> Int
}

struct Point: SendUI {
    
    func SetColor() -> Int {
        return 254 + 1
    }
    
    func setY() -> Int {
        return 100
    }
}

class ConfigConvert {
    
    let isRunning: Bool = true
    
    func check() -> Bool {
        
        return self.isRunning
        
    }
}

func DateNow() -> DateFormatter {
    
    return DateFormatter()
}

func main() -> Void {
    
    let workingAppConfig = ConfigConvert()
    
    if (workingAppConfig.check()) {
    
        let format = DateNow()
        format.dateFormat = "MM/dd/yyyy"
        
        format.dateStyle = .medium
        let dateNow = format.string(from: Date())
        
        print(dateNow)

        let colorNum = Point()
        
        let colorR: Int = Int.random(in: 1..<colorNum.SetColor())
        let colorG: Int = Int.random(in: 1..<colorNum.SetColor())
        let colorB: Int = Int.random(in: 1..<colorNum.SetColor())
        
        print("R: \(colorR), G: \(colorG), B: \(colorB)")

        let app = Init()
        print(app.get())
    }
}

func upper(name: String) -> String {
    return name.uppercased()
}

main()
