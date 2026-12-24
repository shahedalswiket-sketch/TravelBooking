# TravelBooking

An ANTLR4 grammar that treats a travel booking as a language. Each user action is a token, and a booking is valid only if its actions come in the right order.

University project for Language Theory & Finite Automata, Imam Abdulrahman Bin Faisal University.

## The rule

```
login search selectFlight [selectHotel] [services...] enterPassengers
review [modify review]... confirm pay [logout]
```

Services are `addInsurance`, `addBaggage` and `addCarRental`, in any order and any number. Parts in brackets are optional.

## Examples

| Input | Result |
|---|---|
| `login search selectFlight enterPassengers review confirm pay` | Accepted |
| `login search selectFlight selectHotel addInsurance enterPassengers review modify review confirm pay logout` | Accepted |
| `login search enterPassengers review confirm pay` | Rejected: no flight selected |
| `search login` | Rejected: must start with login |

## Run it

You need Java and [ANTLR4](https://www.antlr.org/). With `antlr4` and `grun` set up as in the ANTLR getting started guide:

```bash
antlr4 TravelBooking.g4
javac TravelBooking*.java
echo "login search selectFlight enterPassengers review confirm pay" | grun TravelBooking booking -tree
```

A valid booking prints its parse tree with no errors.
