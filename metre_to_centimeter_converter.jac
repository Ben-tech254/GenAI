"""Metres to Centimetres Converter (Web + CLI)"""

walker Converter {
    has metres: float;

    """Convert metres to centimetres"""
    can convert with `root entry;
}

# Implementation of the conversion
impl Converter.convert {
    let cm = self.metres * 100;
    print(f"{self.metres} metres = {cm} centimetres");
    return cm;
}

# CLI mode
with entry:__main__ {
    user_input = input("Enter value in metres: ");
    if user_input.isdigit() or "." in user_input {
        value = float(user_input);
        root spawn Converter(value);
    } else {
        print("Invalid input! Please enter a number.");
    }
}
