grammar TravelBooking;

// ============================================================
//  PARSER RULES
// ============================================================

// Root rule: a complete booking session
booking
    : login search selectFlight selectHotel? optionalServices*
      enterPassengers reviewBlock confirm pay logout? EOF
    ;

// A single selectHotel (optional, must follow selectFlight)
selectHotel
    : SELECT_HOTEL
    ;

// Zero or more optional services in any order
optionalServices
    : addInsurance
    | addBaggage
    | addCarRental
    ;

addInsurance  : ADD_INSURANCE  ;
addBaggage    : ADD_BAGGAGE    ;
addCarRental  : ADD_CAR_RENTAL ;

// review followed by optional (modify review)+ loops
reviewBlock
    : review (modify review)*
    ;

login           : LOGIN           ;
search          : SEARCH          ;
selectFlight    : SELECT_FLIGHT   ;
enterPassengers : ENTER_PASSENGERS;
review          : REVIEW          ;
modify          : MODIFY          ;
confirm         : CONFIRM         ;
pay             : PAY             ;
logout          : LOGOUT          ;


// ============================================================
//  LEXER RULES  (keyword tokens)
// ============================================================

LOGIN             : 'login'            ;
SEARCH            : 'search'           ;
SELECT_FLIGHT     : 'selectFlight'     ;
SELECT_HOTEL      : 'selectHotel'      ;
ADD_INSURANCE     : 'addInsurance'     ;
ADD_BAGGAGE       : 'addBaggage'       ;
ADD_CAR_RENTAL    : 'addCarRental'     ;
ENTER_PASSENGERS  : 'enterPassengers'  ;
REVIEW            : 'review'           ;
MODIFY            : 'modify'           ;
CONFIRM           : 'confirm'          ;
PAY               : 'pay'              ;
LOGOUT            : 'logout'           ;

// Skip whitespace between tokens
WS : [ \t\r\n]+ -> skip ;
