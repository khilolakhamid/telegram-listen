extension ChatMessage {
    static let utya = [
        ChatMessage(id: "m1", text: pondDrama, time: "09:41", voice: "VoiceUtya1"),
    ]

    static let gerald = [
        ChatMessage(id: "g1", text: "Gerald, did you take Utya’s bread?", time: "08:58", isOutgoing: true, voice: "VoiceGerald1"),
        ChatMessage(id: "g2", text: "Coo.", time: "08:59", voice: "VoiceGerald2"),
        ChatMessage(id: "g3", text: "Is that a yes?", time: "09:00", isOutgoing: true, voice: "VoiceGerald3"),
        ChatMessage(id: "g4", text: "Coo.", time: "09:01", voice: "VoiceGerald4"),
    ]

    static let pond = [
        ChatMessage(id: "n1", text: "Good morning. What was that noise?", time: "08:14", sender: .goose, voice: "VoicePond1"),
        ChatMessage(id: "n2", text: "I didn’t hear anything. I was asleep.", time: "08:16", sender: .pepe, voice: "VoicePond2"),
        ChatMessage(id: "n3", text: "Coo.", time: "08:17", sender: .gerald, voice: "VoicePond3"),
        ChatMessage(id: "n4", text: "I can explain everything. So", time: "08:20", sender: .turtle, voice: "VoicePond4"),
        ChatMessage(id: "n5", text: "Who was screaming for four minutes this morning?", time: "09:05", sender: .goose, voice: "VoicePond5"),
    ]

    static let goose = [
        ChatMessage(id: "h1", text: "Did you hear the screaming this morning?", time: "08:51", voice: "VoiceGoose1"),
        ChatMessage(id: "h2", text: "No. What happened?", time: "08:53", isOutgoing: true, voice: "VoiceGoose2"),
        ChatMessage(id: "h3", text: "Something about bread. I wouldn’t know. I don’t eat carbs.", time: "08:55", voice: "VoiceGoose3"),
    ]

    static let turtle = [
        ChatMessage(id: "t1", text: "I saw who took the bread.", time: "08:24", voice: "VoiceTurtle1"),
        ChatMessage(id: "t2", text: "Who was it?", time: "08:25", isOutgoing: true, voice: "VoiceTurtle2"),
        ChatMessage(id: "t3", text: "It’s a long story. First, I woke up.", time: "08:40", voice: "VoiceTurtle3"),
    ]

    static let pepe = [
        ChatMessage(id: "p1", text: "Hey. Did Utya write to you today?", time: "09:20", voice: "VoicePepe1"),
        ChatMessage(id: "p2", text: "Not yet. Why?", time: "09:22", isOutgoing: true, voice: "VoicePepe2"),
        ChatMessage(id: "p3", text: "No reason. If he asks about the bread, I was asleep. I saw nothing. And I definitely didn’t blink twice.", time: "09:24", voice: "VoicePepe3"),
    ]

    static let dog = [
        ChatMessage(id: "d1", text: "Good afternoon. Have you read the contract?", time: "16:05", voice: "VoiceDog1"),
        ChatMessage(id: "d2", text: "Yes. One change: in section 4, payment should be within 14 days, not 30.", time: "16:12", isOutgoing: true, voice: "VoiceDog2"),
        ChatMessage(id: "d3", text: "Agreed. The lawyer will send the corrected version tonight. We sign on Monday at 10:00. Please bring your passport.", time: "16:20", voice: "VoiceDog3"),
        ChatMessage(id: "d4", text: "Thank you. I’ll review it tonight and be there at 10:00.", time: "16:23", isOutgoing: true, voice: "VoiceDog4"),
    ]

    static let saved = [
        ChatMessage(id: "s1", text: "Buy bread for Utya. Sourdough only. Last time I brought a baguette, and he didn’t talk to me for two days.", time: "20:15", isOutgoing: true, voice: "VoiceSaved1"),
    ]

    private static let pondDrama = """
        We need to talk. Something happened at the pond :shush:

        Okay. So this morning I woke up, stretched my wings, said good morning to the pond, and went to check on my bread. You know the one. The sourdough. The good one I was saving for Sunday.

        It was GONE :mindBlown:

        Not half of it. Not a nibble. The whole loaf. All that was left was three crumbs and one very suspicious feather. A gray feather. I am yellow. You see where I’m going with this.

        I stayed calm. I only screamed for about four minutes. Then I started my investigation.

        First, I talked to the frog. He said he didn’t see anything, but he blinked twice, and frogs only do that when they’re hiding something. The turtle promised to tell me everything, but she talks so slowly that I had to leave before she finished her first sentence. The goose told me he doesn’t eat carbs. Nobody asked him.

        And then I saw Gerald. The pigeon. Just sitting on a bench, humming, with crumbs ALL over his chest. I asked him where he was last night. He said, “Coo.” I asked him again. He said, “Coo,” but this time he looked away.

        So I followed him. For two hours. Behind a bush, under a bridge, and once inside a shopping bag. And do you know where he took me? To a tiny nest behind the bakery, with five baby pigeons in it, all fast asleep on MY sourdough. They were using it as a pillow.

        I had a whole speech prepared. I practiced it in front of my reflection and everything. But then the smallest one opened one eye, looked at me, and said, “Quack.” A pigeon. Said quack. To me.

        So anyway, I’m an uncle now :nervousLaugh:

        Please bring more bread. Two loaves. Maybe three. And don’t tell the goose.
        """
}
