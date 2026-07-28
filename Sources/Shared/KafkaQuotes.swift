import Foundation

/// A collection of curated Franz Kafka quotes from his novels, short stories,
/// aphorisms, letters, and diaries.
public struct KafkaQuotes {

    /// A single quote with its source attribution.
    public struct Quote: Codable, Equatable, Sendable {
        public let text: String
        public let source: String

        public init(text: String, source: String) {
            self.text = text
            self.source = source
        }
    }

    /// All available Kafka quotes.
    public static let allQuotes: [Quote] = [
        // The Metamorphosis
        Quote(
            text: "One morning, when Gregor Samsa woke from troubled dreams, he found himself transformed in his bed into a horrible vermin.",
            source: "The Metamorphosis"
        ),
        Quote(
            text: "I cannot make you understand. I cannot make anyone understand what is happening inside me. I cannot even explain it to myself.",
            source: "The Metamorphosis"
        ),
        Quote(
            text: "Was he an animal, that music could move him so? He felt as if the way to the unknown nourishment he longed for were coming to light.",
            source: "The Metamorphosis"
        ),

        // The Trial
        Quote(
            text: "Someone must have slandered Josef K., for one morning, without having done anything truly wrong, he was arrested.",
            source: "The Trial"
        ),
        Quote(
            text: "It is not necessary to accept everything as true, one must only accept it as necessary.",
            source: "The Trial"
        ),
        Quote(
            text: "Logic may indeed be unshakable, but it cannot withstand a man who is determined to live.",
            source: "The Trial"
        ),
        Quote(
            text: "The right understanding of any matter and a misunderstanding of the same matter do not wholly exclude each other.",
            source: "The Trial"
        ),

        // The Castle
        Quote(
            text: "It's impossible to go through life without trust; that is to be imprisoned in the worst cell of all, oneself.",
            source: "The Castle"
        ),
        Quote(
            text: "Suffering is the positive element in this world, indeed it is the only link between this world and the positive.",
            source: "The Castle"
        ),
        Quote(
            text: "There is nothing besides a spiritual world; what we call the world of the senses is the Evil in the spiritual world.",
            source: "The Castle"
        ),

        // Aphorisms
        Quote(
            text: "A cage went in search of a bird.",
            source: "Aphorisms"
        ),
        Quote(
            text: "In the fight between you and the world, back the world.",
            source: "Aphorisms"
        ),
        Quote(
            text: "There are only two things. Truth and lies. Truth is indivisible, hence it cannot recognize itself; anyone who wants to recognize it has to be a lie.",
            source: "Aphorisms"
        ),
        Quote(
            text: "Paths are made by walking.",
            source: "Aphorisms"
        ),
        Quote(
            text: "Beyond a certain point there is no return. This point has to be reached.",
            source: "Aphorisms"
        ),
        Quote(
            text: "From a certain point onward there is no longer any turning back. That is the point that must be reached.",
            source: "Aphorisms"
        ),
        Quote(
            text: "The meaning of life is that it stops.",
            source: "Aphorisms"
        ),
        Quote(
            text: "Start with what is right rather than what is acceptable.",
            source: "Aphorisms"
        ),

        // Letters to Milena
        Quote(
            text: "I am a cage, in search of a bird.",
            source: "Letters to Milena"
        ),
        Quote(
            text: "Youth is happy because it has the capacity to see beauty. Anyone who keeps the ability to see beauty never grows old.",
            source: "Letters to Milena"
        ),
        Quote(
            text: "Don't bend; don't water it down; don't try to make it logical; don't edit your own soul according to the fashion.",
            source: "Letters to Milena"
        ),

        // Letters to Felice
        Quote(
            text: "I am free and that is why I am lost.",
            source: "Letters to Felice"
        ),
        Quote(
            text: "A book must be the axe for the frozen sea within us.",
            source: "Letters to Felice"
        ),

        // Diaries
        Quote(
            text: "I think we ought to read only the kind of books that wound or stab us.",
            source: "Diaries"
        ),
        Quote(
            text: "In the struggle between yourself and the world, second the world.",
            source: "Diaries"
        ),
        Quote(
            text: "I am a memory come alive. Hence my insomnia.",
            source: "Diaries"
        ),
        Quote(
            text: "By believing passionately in something that still does not exist, we create it. The nonexistent is whatever we have not sufficiently desired.",
            source: "Diaries"
        ),
        Quote(
            text: "I need solitude for my writing; not like a hermit, that would not be enough, but like a dead man.",
            source: "Diaries"
        ),
        Quote(
            text: "Writing is utter solitude, the descent into the cold abyss of oneself.",
            source: "Diaries"
        ),

        // Short Stories and Other Works
        Quote(
            text: "Association with human beings lures one into self-observation.",
            source: "The Zuerau Aphorisms"
        ),
        Quote(
            text: "Every revolution evaporates and leaves behind only the slime of a new bureaucracy.",
            source: "The Great Wall of China"
        ),
        Quote(
            text: "I usually solve problems by letting them devour me.",
            source: "Letters"
        ),
        Quote(
            text: "Many a book is like a key to unknown chambers within the castle of one's own self.",
            source: "Letters"
        ),
        Quote(
            text: "My guiding principle is this: Guilt is never to be doubted.",
            source: "In the Penal Colony"
        ),
        Quote(
            text: "Life's splendor forever lies in wait about each one of us in all its fullness, but veiled from view, deep down, invisible, far off.",
            source: "Diaries"
        ),
        Quote(
            text: "I am in chains. Don't touch my chains.",
            source: "The Blue Octavo Notebooks"
        ),
        Quote(
            text: "Believing in progress does not mean believing that any progress has yet been made.",
            source: "The Blue Octavo Notebooks"
        )
    ]

    /// Returns a random quote from the collection.
    public static func randomQuote() -> Quote {
        allQuotes.randomElement() ?? allQuotes[0]
    }

    /// Returns a quote seeded by the current date and hour, so the same quote
    /// is shown consistently within a time window.
    public static func quoteForCurrentInterval() -> Quote {
        let calendar = Calendar.current
        let now = Date()
        let components = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: now)

        // Create a seed based on date/time that changes every 10 minutes
        let minuteBlock = (components.minute ?? 0) / 10
        let seed = (components.year ?? 2024) * 1000000
            + (components.month ?? 1) * 10000
            + (components.day ?? 1) * 100
            + (components.hour ?? 0) * 10
            + minuteBlock

        let index = abs(seed) % allQuotes.count
        return allQuotes[index]
    }

    /// Returns a quote at a specific index (wraps around if out of bounds).
    public static func quote(at index: Int) -> Quote {
        let safeIndex = abs(index) % allQuotes.count
        return allQuotes[safeIndex]
    }
}
