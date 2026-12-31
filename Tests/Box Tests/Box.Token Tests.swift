import Box
import Testing

@Suite struct `Box.Token Tests` {}

extension `Box.Token Tests` {
    @Test
    func `a token made from a text describes itself as that text`() {
        let text: Swift.String = "token"
        let token = Box.Token(text)

        #expect(token.description == text)
        #expect(token == Box.Token(rawValue: text))
    }
}
