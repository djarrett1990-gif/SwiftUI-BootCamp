//
//  Project 2 .swift
//  ios_bc_projects
//
//  Created by De'Andre on 11/4/26.
//

import Foundation
import SwiftUI

// HOURLY FORECAST

struct Hourly: View{
    var time: String
    var icon: String
    var temp: Int
    
    var body:some View{
        VStack(spacing: 5){
            Text("\(time)")
                .font(.footnote)
                .fontWeight(.bold)
            Image(systemName: "\(icon)")
                .foregroundStyle(.primary)
            Text("\(temp)°")
                .font(.footnote)
                .fontWeight(.bold)
        }
    }
}
struct fcHour: Identifiable{
    var id = UUID()
    var time: String
    var icon: String
    var temp: Int
}
struct HourlyForecastView: View {
    let Hourlyforcasts: [fcHour] = [fcHour(time:"Now", icon:"sun.max.fill" , temp:54),
                                    fcHour(time:"1PM", icon:"sun.max.fill" , temp:55),
                                    fcHour(time:"2PM", icon:"sun.max.fill" , temp:57),
                                    fcHour(time:"3PM", icon:"cloud.sun" , temp:53),
                                    fcHour(time:"4PM", icon:"sun.max.fill" , temp:51),
                                    fcHour(time:"5PM", icon:"cloud" , temp:50),
                                    fcHour(time:"6PM", icon:"cloud" , temp:48),
                                    fcHour(time:"7PM", icon:"cloud" , temp:45),
                                    fcHour(time:"8PM", icon:"moon.fill" , temp:43),
                                    fcHour(time:"9PM", icon:"moon.fill" , temp:42)]
    var body: some View{
        ScrollView(.horizontal){
            HStack(alignment: .center, spacing: 20){
                ForEach(Hourlyforcasts){ fcHour in
                    Hourly(time: fcHour.time, icon: fcHour.icon , temp: fcHour.temp )
                }
            }
            .padding(10)
            .background(.blue.opacity(0.5))
            .cornerRadius(10)
        }
            
    }
}
// 10-DAY FORECAST
struct WeeklyForecastView: View{
    var day: String
    var icon: String
    var lowTemp: Int
    var highTemp: Int
    
    var body: some View{
        HStack(spacing: 30){
            HStack(spacing: 20){
                Text("\(day)")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Image(systemName:"\(icon)" )
                    .font(.title2)
                    .foregroundStyle(.primary)
                    .fontWeight(.bold)
            }
            
            HStack(spacing: 5){
                Text("\(lowTemp)°")
                ZStack{
                    RoundedRectangle(cornerRadius: 90)
                        .fill(Color.cyan)
                        .frame(width: 50, height: 9)
                    RoundedRectangle(cornerRadius: 90)
                        .fill(Color.blue)
                        .frame(width: 40, height: 5)
                }
                Text("\(highTemp)°")
            }
        }
    }
}
struct dayCast: Identifiable {
    var id = UUID()
    var day: String
    var icon: String
    var lowTemp: Int
    var highTemp: Int
}

struct WeeklyRowView: View{
    let singleDay: [dayCast] = [dayCast(day:"Today", icon:"cloud", lowTemp: 45, highTemp: 57),
                                dayCast(day:"Mon", icon:"sun.max.fill", lowTemp: 54, highTemp: 70),
                                dayCast(day:"Tue", icon:"cloud.drizzle", lowTemp: 43, highTemp: 52),
                                dayCast(day:"Wed", icon:"cloud.rain", lowTemp: 33, highTemp: 45),
                                dayCast(day:"Thu", icon:"sun.max.fill", lowTemp: 28, highTemp: 32),
                                dayCast(day:"Fri", icon:"cloud", lowTemp: 25, highTemp: 33),
                                dayCast(day:"Sat", icon:"snowflake", lowTemp: 23, highTemp: 30),
                                dayCast(day:"Sun", icon:"snowflake", lowTemp: 21, highTemp: 29),
                                dayCast(day:"Mon", icon:"sun.max.fill", lowTemp: 30, highTemp: 43),
                                dayCast(day:"Tue", icon:"cloud.sun", lowTemp: 40, highTemp: 53),]
    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 15){
                ForEach(singleDay){ dayCast in
                    WeeklyForecastView(day: dayCast.day, icon: dayCast.icon, lowTemp: dayCast.lowTemp, highTemp: dayCast.highTemp)
                }
            }
            .padding(20)
            .background(.blue.opacity(0.5))
            .cornerRadius(10)
        }
    }
}

// Project 2 View Struct
struct Project2View: View{
    var body: some View{
        VStack(alignment: .center, spacing: 4){
            VStack(alignment: .center, spacing: 4){
                Text("Chapel Hill")
                    .font(.title2)
                Text("55°")
                    .font(.title)
                Text("Sunny")
                    .font(.caption)
                HStack{
                    Text("H:57°")
                    Text("L:45°")
                }
                .font(.headline)
            }
            Spacer()
            HourlyForecastView()
            WeeklyRowView()
            Spacer()
        }
    }
}

// Priview Struct
struct Project2_Viewer: PreviewProvider {
    static var previews: some View{
        Project2View()
    }
}

//*****************
// Project Notes
//*****************

// Hourly Forecast UI background touches UI - Ask for fix
// note, DID NOT rewrite code stucture so, in 10-DAY-FORECAST day, icon, and temp dispaly were vertically aligned
// note, DID NOT know, in 10-DAY_FORECAST, how to randomize temp bar width and postion
// note, COULD NOT figure out how to implement unique icon colors with varible input on method color name, ex .foregroundStyle(.blue)
