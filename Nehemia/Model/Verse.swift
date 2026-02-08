//
//  Verse.swift
//  Nehemia
//
//  Created by Andreas Høyland on 26/01/2026.
//

import Foundation

struct Verse: Identifiable {
    var id: UUID
    var number: Int
    var chapter: Int
    var text: String
    
    init(number: Int, chapter: Int, text: String) {
        self.number = number
        self.chapter = chapter
        self.text = text
        self.id = UUID(uuidString: UUID().uuidString)!
    }
    
    static func example() -> Verse {
        Verse(number: 1, chapter: 1, text: "I begynnelsen skapte Gud himmelen og jorden.")
    }
    
    static func examples() -> [Verse] {
        [
            Verse(number: 1, chapter: 1, text: "I begynnelsen skapte Gud himmelen og jorden."),
            Verse(number: 2, chapter: 1, text: "Jorden var øde og tom, mørke lå over dypet, og Guds ånd svevde over vannet."),
            Verse(number: 3, chapter: 1, text: "Da sa Gud: \"Det skal bli lys!\" Og det ble lys."),
            Verse(number: 4, chapter: 1, text: "Gud så at lyset var godt, og Gud skilte lyset fra mørket."),
            Verse(number: 5, chapter: 1, text: "Gud kalte lyset dag, og mørket kalte han natt. Og det ble kveld, og det ble morgen, første dag."),
            Verse(number: 6, chapter: 1, text: "Gud sa: \"Det skal bli en hvelving midt i vannet! Den skal skille vann fra vann.\""),
            Verse(number: 7, chapter: 1, text: "Gud laget hvelvingen og skilte vannet som er under hvelvingen, fra vannet som er over hvelvingen. Og det ble slik."),
            Verse(number: 8, chapter: 1, text: "Gud kalte hvelvingen himmel. Og det ble kveld, og det ble morgen, andre dag."),
            Verse(number: 9, chapter: 1, text: "Gud sa: \"Vannet under himmelen skal samle seg på ett sted! Det tørre landet skal komme til syne.\" Og det ble slik."),
            Verse(number: 10, chapter: 1, text: "Gud kalte det tørre landet jord, og vannet som hadde samlet seg, kalte han hav. Og Gud så at det var godt."),
            Verse(number: 11, chapter: 1, text: "Gud sa: \"Jorden skal bli grønn! Grønne vekster skal gro på jorden, planter som setter frø, og frukttrær som bærer frukt med frø i, av alle slag.\" Og det ble slik."),
            Verse(number: 12, chapter: 1, text: "Jorden bar fram grønne vekster, planter som setter frø, av alle slag, og trær som bærer frukt med frø i, av alle slag. Og Gud så at det var godt."),
            Verse(number: 13, chapter: 1, text: "Og det ble kveld, og det ble morgen, tredje dag."),
            Verse(number: 14, chapter: 1, text: "Gud sa: \"Det skal bli lys på himmelhvelvingen til å skille dag fra natt! De skal være tegn for høytider, dager og år."),
            Verse(number: 15, chapter: 1, text: "De skal være lys på himmelhvelvingen og skinne over jorden.\" Og det ble slik."),
            Verse(number: 16, chapter: 1, text: "Gud laget de to store lysene, det største lyset til å herske over dagen og det minste lyset til å herske over natten, og stjernene."),
            Verse(number: 17, chapter: 1, text: "Gud satte dem på himmelhvelvingen til å lyse over jorden,"),
            Verse(number: 18, chapter: 1, text: "til å herske over dagen og over natten og til å skille lyset fra mørket. Og Gud så at det var godt."),
            Verse(number: 19, chapter: 1, text: "Og det ble kveld, og det ble morgen, fjerde dag."),
            Verse(number: 20, chapter: 1, text: "Gud sa: \"Vannet skal myldre av levende skapninger! Fugler skal fly over jorden, under himmelhvelvingen.\""),
            Verse(number: 21, chapter: 1, text: "Og Gud skapte de store sjødyrene og hver levende skapning av alle de slag som vannet kryr og myldrer av, og alle slags fugler med vinger. Og Gud så at det var godt."),
            Verse(number: 22, chapter: 1, text: "Gud velsignet dem og sa: \"Vær fruktbare og bli mange og fyll vannet i havet! Og fuglene skal bli mange på jorden.\""),
            Verse(number: 23, chapter: 1, text: "Og det ble kveld, og det ble morgen, femte dag."),
            Verse(number: 24, chapter: 1, text: "Gud sa: \"Jorden skal bære fram alle slags levende skapninger: fe, kryp og ville dyr av alle slag!\" Og det ble slik."),
            Verse(number: 25, chapter: 1, text: "Gud laget alle slags ville dyr og alle slags fe og alle slags kryp på marken. Og Gud så at det var godt."),
            Verse(number: 26, chapter: 1, text: "Gud sa: \"La oss lage mennesker i vårt bilde, så de ligner oss! De skal råde over fiskene i havet og fuglene under himmelen, over feet og alle ville dyr og alt krypet som det kryr av på jorden.\""),
            Verse(number: 27, chapter: 1, text: "Og Gud skapte mennesket i sitt bilde, i Guds bilde skapte han det, som mann og kvinne skapte han dem."),
            Verse(number: 28, chapter: 1, text: "Gud velsignet dem og sa til dem: \"Vær fruktbare og bli mange, fyll jorden og legg den under dere! Dere skal råde over fiskene i havet og over fuglene under himmelen og over alle dyr som det kryr av på jorden.\""),
            Verse(number: 29, chapter: 1, text: "Og Gud sa: \"Se, jeg gir dere alle planter som setter frø, alle som finnes på hele jorden, og alle trær som bærer frukt med frø i. Det skal dere ha å spise."),
            Verse(number: 30, chapter: 1, text: "Og til alle dyr på jorden og til alle fugler under himmelen og til alt som kryper på jorden, alt som har livsånde i seg, gir jeg alle grønne planter å spise.\" Og det ble slik."),
            Verse(number: 31, chapter: 1, text: "Gud så på alt det han hadde gjort, og se, det var svært godt! Og det ble kveld, og det ble morgen, sjette dag."),
        ]
    }
}
