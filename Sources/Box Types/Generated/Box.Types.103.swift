public import Box_Types_1
public import JSON

extension Box {
    public enum SignRequestSignerInputValidation: Hashable, Sendable, JSON.Coded {
        indirect case signRequestSignerInputEmailValidation(Box.SignRequestSignerInputEmailValidation)
        indirect case signRequestSignerInputCustomValidation(Box.SignRequestSignerInputCustomValidation)
        indirect case signRequestSignerInputZipValidation(Box.SignRequestSignerInputZIPValidation)
        indirect case signRequestSignerInputZip4Validation(Box.SignRequestSignerInputZIP4Validation)
        indirect case signRequestSignerInputZipjpValidation(Box.SignRequestSignerInputZIPJPValidation)
        indirect case signRequestSignerInputSsnValidation(Box.SignRequestSignerInputSSNValidation)
        indirect case signRequestSignerInputNumberWithPeriodValidation(Box.SignRequestSignerInputNumberWithPeriodValidation)
        indirect case signRequestSignerInputNumberWithCommaValidation(Box.SignRequestSignerInputNumberWithCommaValidation)
        indirect case signRequestSignerInputDateIsoValidation(Box.SignRequestSignerInputDateISOValidation)
        indirect case signRequestSignerInputDateUsValidation(Box.SignRequestSignerInputDateUSValidation)
        indirect case signRequestSignerInputDateEuValidation(Box.SignRequestSignerInputDateEUValidation)
        indirect case signRequestSignerInputDateAsiaValidation(Box.SignRequestSignerInputDateAsiaValidation)
        case other(JSON)
    }
}

extension Box.SignRequestSignerInputValidation {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["validation_type"] == .string("email") {
                    return .signRequestSignerInputEmailValidation(try Box.SignRequestSignerInputEmailValidation.coder.parse(json: json))
                }
                if json.isObject && json["validation_type"] == .string("custom") {
                    return .signRequestSignerInputCustomValidation(try Box.SignRequestSignerInputCustomValidation.coder.parse(json: json))
                }
                if json.isObject && json["validation_type"] == .string("zip") { return .signRequestSignerInputZipValidation(try Box.SignRequestSignerInputZIPValidation.coder.parse(json: json)) }
                if json.isObject && json["validation_type"] == .string("zip_4") { return .signRequestSignerInputZip4Validation(try Box.SignRequestSignerInputZIP4Validation.coder.parse(json: json)) }
                if json.isObject && json["validation_type"] == .string("zip_jp") {
                    return .signRequestSignerInputZipjpValidation(try Box.SignRequestSignerInputZIPJPValidation.coder.parse(json: json))
                }
                if json.isObject && json["validation_type"] == .string("ssn") { return .signRequestSignerInputSsnValidation(try Box.SignRequestSignerInputSSNValidation.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .signRequestSignerInputNumberWithPeriodValidation(try Box.SignRequestSignerInputNumberWithPeriodValidation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .signRequestSignerInputNumberWithCommaValidation(try Box.SignRequestSignerInputNumberWithCommaValidation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .signRequestSignerInputDateIsoValidation(try Box.SignRequestSignerInputDateISOValidation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .signRequestSignerInputDateUsValidation(try Box.SignRequestSignerInputDateUSValidation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .signRequestSignerInputDateEuValidation(try Box.SignRequestSignerInputDateEUValidation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .signRequestSignerInputDateAsiaValidation(try Box.SignRequestSignerInputDateAsiaValidation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .signRequestSignerInputEmailValidation(let value): try Box.SignRequestSignerInputEmailValidation.coder.json(value)
                case .signRequestSignerInputCustomValidation(let value): try Box.SignRequestSignerInputCustomValidation.coder.json(value)
                case .signRequestSignerInputZipValidation(let value): try Box.SignRequestSignerInputZIPValidation.coder.json(value)
                case .signRequestSignerInputZip4Validation(let value): try Box.SignRequestSignerInputZIP4Validation.coder.json(value)
                case .signRequestSignerInputZipjpValidation(let value): try Box.SignRequestSignerInputZIPJPValidation.coder.json(value)
                case .signRequestSignerInputSsnValidation(let value): try Box.SignRequestSignerInputSSNValidation.coder.json(value)
                case .signRequestSignerInputNumberWithPeriodValidation(let value): try Box.SignRequestSignerInputNumberWithPeriodValidation.coder.json(value)
                case .signRequestSignerInputNumberWithCommaValidation(let value): try Box.SignRequestSignerInputNumberWithCommaValidation.coder.json(value)
                case .signRequestSignerInputDateIsoValidation(let value): try Box.SignRequestSignerInputDateISOValidation.coder.json(value)
                case .signRequestSignerInputDateUsValidation(let value): try Box.SignRequestSignerInputDateUSValidation.coder.json(value)
                case .signRequestSignerInputDateEuValidation(let value): try Box.SignRequestSignerInputDateEUValidation.coder.json(value)
                case .signRequestSignerInputDateAsiaValidation(let value): try Box.SignRequestSignerInputDateAsiaValidation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
