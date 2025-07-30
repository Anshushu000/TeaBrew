//
//  NavigationTitleColor.swift
//  TeaBrew
//
//  Created by anshu Li on 24/07/25.
//

import SwiftUI


/// Change Navigation Title Color
struct NavigationTitleColor{
    var color : Color = .text1
    
    init(){
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.text1]
        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor.text1]
    }
    
}




