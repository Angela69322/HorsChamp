//
//  Data.swift
//  HorsChamp
//
//  Created by  Ixart on 30/11/2026.
//

import Foundation


struct Film: Identifiable, Hashable {
    let id = UUID()
    var titre: String
    var genre: String
    var duree: Int
    var synopsis: String
    var affiche: String            // lien (sinon mettre les imgs)
    var dateSortie: Date? = nil
    var realisateur: String
    var bandeAnnonce: String? = nil
    var estArtEtEssai: Bool = true
    var estCoupDeCoeur: Bool = false

    //transforme minute en heures genre 1H23
    var dureeTexte: String { "\(duree / 60) h \(String(format: "%02d", duree % 60))" }
}

struct Cinema: Identifiable, Hashable {
    let id = UUID()
    var nom: String
    var adresse: String
    var ville: String
    var latitude: Double
    var longitude: Double
    var note: Double? = nil
    var nombreAvis: Int? = nil
    var tarifPlein: Double? = nil
    var tarifReduit: Double? = nil
    var siteWeb: String? = nil
}

enum VersionFilm: String, Hashable {
    case vf = "VF"
    case vost = "VOST"
}

struct Seance: Identifiable, Hashable {
    let id = UUID()
    var film: Film
    var cinema: Cinema
    var debut: Date
    var version: VersionFilm
    var horaire: String { debut.formatted(date: .omitted, time: .shortened) }
}

enum RoleProfil: String, CaseIterable, Identifiable {
    case realisateur = "Réalisateur"
    case producteur = "Producteur"
    var id: String { rawValue }//associe son id pour chaque var producteur a prodcuteur
}

struct Profil: Identifiable, Hashable {
    let id = UUID()
    var nom: String
    var prenom: String
    var email: String
    var role: RoleProfil
    var ville: String
    var biographie: String = ""
    var siteOuReseau: String? = nil
    var photo: Data? = nil
}



//les affiches sont des liens (AsyncImage)les  remplacé si besoin avec assetes ect...
private func date(_ s: String) -> Date {
    let f = DateFormatter()
    f.locale = Locale(identifier: "fr_FR")
    f.timeZone = TimeZone(identifier: "Europe/Paris")
    f.dateFormat = "yyyy-MM-dd'T'HH:mm"
    return f.date(from: s) ?? .now
}



// MARK: - Films
let gabin = Film(
    titre: "Gabin", genre: "Documentaire", duree: 102,
    synopsis: "Dans le nord de la France, Gabin, le petit dernier de la famille Jourdel, est destiné à reprendre la boucherie de son père. Tiraillé entre loyauté familiale et envies d'échappées, il a d'autres rêves : dresser une vache de concours, devenir éleveur canin, sauver la ferme de sa mère de la faillite. GABIN nous plonge dans la vie de ce jeune garçon, de ses 8 à ses 18 ans.",
    affiche: "https://cinemedia.cine.digital/medias/1/f5/f5065bcd-5bb7-4e47-9783-333476d3983d.jpeg",
    realisateur: "Maxence Voiseux", bandeAnnonce: "https://cinemedia.cine.digital/medias/1/ca/caf36c2c-4c34-4153-a845-cad0a68d1d21.mp4",
    estArtEtEssai: true, estCoupDeCoeur: false)
let gradiva = Film(
    titre: "La Gradiva", genre: "Drame", duree: 95,
    synopsis: "Un groupe de lycéens français part en voyage scolaire à Naples pour découvrir les ruines de Pompéi et ses corps pétrifiés par le Vésuve. C'est là que le vertige les saisit brutalement. L'un après l'autre, ils se laissent submerger par le désir et la colère jusqu'à s'y abandonner complètement.",
    affiche: "https://cinemedia.cine.digital/medias/1/be/be6dc464-0c81-4a1d-be12-4c4cec310d50.jpeg",
    realisateur: "Marine Atlan", bandeAnnonce: "https://cinemedia.cine.digital/medias/1/cd/cdf58704-152f-4d13-a096-acdc1b264ead.mp4",
    estArtEtEssai: true, estCoupDeCoeur: false)
let braves = Film(
    titre: "Les Braves", genre: "Drame historique", duree: 128,
    synopsis: "1916. Première guerre mondiale. Front belge. Pierre vient de rejoindre les troupes, impatient de faire ses preuves. Derrière les lignes, dans l'équipe de ravitaillement en vivres et en matériel, Francis organise des spectacles pour maintenir le moral des soldats. Alors que les combats font rage, chacun tente d'échapper à la brutalité de la guerre, ne serait-ce qu'un instant.",
    affiche: "https://cinemedia.cine.digital/medias/1/76/763634db-680c-450e-8477-8e0d6e5e8de4.jpeg",
    realisateur: "Lukas Dhont", bandeAnnonce: "https://cinemedia.cine.digital/medias/1/b8/b8c3f103-8d1e-4469-bf95-5975679181de.mp4",
    estArtEtEssai: true, estCoupDeCoeur: false)
let femme = Film(
    titre: "Une femme aujourd'hui", genre: "Comédie", duree: 123,
    synopsis: "Juliette, 30 ans, semble avoir tout pour elle : un poste prestigieux dans la finance, une belle maison, une vie rythmée par les voyages et les amours de passage. Lorsqu'elle est agressée par un collègue, son monde s'effondre. Juliette s'engage alors sur un nouveau chemin pour redonner un sens à sa vie.",
    affiche: "https://cinemedia.cine.digital/medias/1/64/647d2bd2-1148-4df5-91c6-13bb73a32864.jpeg",
    realisateur: "Robert Guédiguian", bandeAnnonce: "https://cinemedia.cine.digital/medias/1/bc/bc31456c-d046-48e5-beb6-4b313f08533d.mp4",
    estArtEtEssai: true, estCoupDeCoeur: true)
let maman = Film(
    titre: "Il faut brûler maman", genre: "Comédie dramatique", duree: 81,
    synopsis: "Dans une famille de croque-morts, deux sœurs et un frère se retrouvent pour les funérailles de leur mère. Le personnel étant en grève, ils doivent accomplir le protocole funéraire par eux-mêmes. Comment s'accorder pour brûler Maman ?",
    affiche: "https://cinemedia.cine.digital/medias/1/c9/c9f97f77-c5d9-485d-86af-41a43019263f.jpeg",
    realisateur: "Albert DUPONTEL", bandeAnnonce: "https://cinemedia.cine.digital/medias/1/15/15c6da1c-2332-40dc-bd1e-94c29f14cd25.mp4",
    estArtEtEssai: true, estCoupDeCoeur: false)
// MARK: - Cinémas
let manutention = Cinema(
    nom: "Utopia Avignon - Manutention", adresse: "4 Rue des Esc. Sainte-Anne", ville: "Avignon",
    latitude: 43.951642, longitude: 4.809105)
let tournefeuille = Cinema(
    nom: "Utopia Tournefeuille", adresse: "Impasse du Château", ville: "Tournefeuille",
    latitude: 43.581452, longitude: 1.345947)
let borderouge = Cinema(
    nom: "Utopia Borderouge", adresse: "59 Avenue Maurice Bourgès-Maunoury", ville: "Toulouse",
    latitude: 43.634012, longitude: 1.451637)
let republique = Cinema(
    nom: "Utopia Avignon - République", adresse: "5 Rue Figuière", ville: "Avignon",
    latitude: 43.947189, longitude: 4.806829)

// MARK: - Séances (20)
let seances: [Seance] = [
    Seance(film: braves, cinema: manutention, debut: date("2026-11-19T11:45"), version: .vost),
    Seance(film: braves, cinema: tournefeuille, debut: date("2026-11-19T13:30"), version: .vf),
    Seance(film: braves, cinema: borderouge, debut: date("2026-11-19T14:40"), version: .vf),
    Seance(film: braves, cinema: republique, debut: date("2026-11-20T14:50"), version: .vost),
    Seance(film: femme, cinema: republique, debut: date("2026-11-19T17:00"), version: .vost),
    Seance(film: femme, cinema: manutention, debut: date("2026-11-20T12:00"), version: .vost),
    Seance(film: femme, cinema: manutention, debut: date("2026-11-21T12:00"), version: .vost),
    Seance(film: femme, cinema: manutention, debut: date("2026-11-23T14:10"), version: .vost),
    Seance(film: gabin, cinema: manutention, debut: date("2026-11-19T14:00"), version: .vost),
    Seance(film: gabin, cinema: manutention, debut: date("2026-11-20T20:45"), version: .vost),
    Seance(film: gabin, cinema: manutention, debut: date("2026-11-21T16:20"), version: .vost),
    Seance(film: gabin, cinema: manutention, debut: date("2026-11-22T14:15"), version: .vost),
    Seance(film: gradiva, cinema: manutention, debut: date("2026-11-20T18:00"), version: .vost),
    Seance(film: gradiva, cinema: republique, debut: date("2026-11-23T16:30"), version: .vost),
    Seance(film: gradiva, cinema: manutention, debut: date("2026-11-24T19:20"), version: .vost),
    Seance(film: gradiva, cinema: republique, debut: date("2026-11-28T12:15"), version: .vost),
    Seance(film: maman, cinema: manutention, debut: date("2026-11-19T13:50"), version: .vost),
    Seance(film: maman, cinema: manutention, debut: date("2026-11-19T18:15"), version: .vost),
    Seance(film: maman, cinema: manutention, debut: date("2026-11-20T12:00"), version: .vost),
    Seance(film: maman, cinema: republique, debut: date("2026-12-06T15:40"), version: .vost),
]
