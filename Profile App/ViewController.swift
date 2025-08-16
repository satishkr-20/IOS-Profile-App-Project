//
//  ViewController.swift
//  Profile App
//
//  Created by Getepay 2022 on 14/02/25.
//

//import UIKit
//
//class ViewController: UIViewController {
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        // Do any additional setup after loading the view.
//    }
//
//
//}
//...
import UIKit
import SwiftUI

//



//class ViewController: UIViewController {
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = .white // Set a background color to see the screen
//        print("View Loaded")
//        
//    }}
//
//    func setupUI() {
//        let label = UILabel()
//        label.text = "Hello, World!"
//        label.textColor = .black
//        label.textAlignment = .center
//        label.frame = CGRect(x: 50, y: 100, width: 200, height: 50)
//        view.addSubview(label)
//    }
//}

//struct ContentView1 : View {
//    var body: some View {
//        Text("hello world!")
//    }
//}
struct ContentView: View {
    var body: some View {
        
        ZStack {
            // Background Image
            Image("course_web")
                .resizable()
                .ignoresSafeArea()

            VStack(alignment: .center) {
                ProfileSection()
                Spacer()
                FollowSection()
            }
            .padding()
        }
    }
}

// MARK: - Profile Section
struct ProfileSection: View {
    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            
            // Profile Image
            Image("man")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)
                .clipShape(Circle())
                .shadow(color: .pink, radius: 5, x: 5, y: 5)

            // Name & Role
            Text("Your Name")
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(.black)
                .shadow(radius: 5)

            Text("iOS | Front-End Developer")
                .foregroundColor(.black)
                .font(.body)

            // Social Icons
            SocialIcons()
        }
    }
}

// MARK: - Social Icons Section
struct SocialIcons: View {
    var body: some View {
        HStack(spacing: 20) {
            Image(systemName: "heart.circle")
            Image(systemName: "network")
            Image(systemName: "message.circle")
            Image(systemName: "phone.circle")
        }
        .font(.system(size: 40))
        .foregroundColor(.black.opacity(0.8))
        .shadow(color: .blue, radius: 5, y: 8)
    }
}

// MARK: - Follow & Stats Section
struct FollowSection: View {
    var body: some View {
        VStack(alignment: .center, spacing: 30) {
            // Follow Button
            Button(action: {
                print("Follow button tapped")
            }) {
                RoundedRectangle(cornerRadius: 25)
                    .frame(width: 200, height: 50)
                    .foregroundColor(.red)
                    .shadow(color: .black, radius: 8, y: 8)
                    .overlay(
                        Text("Follow")
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .font(.system(size: 24))
                    )
            }

            // Stats
            HStack(alignment: .center, spacing: 60) {
                ProfileStat(title: "222", subtitle: "Appreciations")
                ProfileStat(title: "222", subtitle: "Appreciations")
            }
            Text("About You").font(.system(size: 30)).font(.system(.caption))
            Text("I'm IOS Frontend Developer . Welcome to the series of IOS project. Let's dive deeper and create some more exciting projects.").font(.system(.body)).foregroundColor(.black).multilineTextAlignment(.center).lineLimit(4).opacity(0.7)
        }
    }
}

// MARK: - Profile Stat Component
struct ProfileStat: View {
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack {
            Text(title)
                .font(.title)
                .foregroundColor(.pink)
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.gray)
            
        }
        
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
//        ContentView1()
    }
}

