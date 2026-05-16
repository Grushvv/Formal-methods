// Possible states of the telephone
datatype PhoneState = Off | Idle | Dialing | InCall

class Telephone {
  // Current phone state
  var state: PhoneState

  // Ghost variable for specification only
  ghost var callActive: bool

  // Initial state
  constructor ()
    ensures state == Off
    ensures callActive == false
  {
    state := Off;
    callActive := false;
  }

  // Turn the phone on
  method TurnOn()
    requires state == Off
    modifies this
    ensures state == Idle
    ensures callActive == false
  {
    state := Idle;
    callActive := false;
  }

  // Start dialing
  method StartDialing()
    requires state == Idle
    modifies this
    ensures state == Dialing
    ensures callActive == false
  {
    state := Dialing;
    callActive := false;
  }

  // Connect the call
  method ConnectCall()
    requires state == Dialing
    modifies this
    ensures state == InCall
    ensures callActive == true
  {
    state := InCall;
    callActive := true;
  }

  // End the call
  method EndCall()
    requires state == InCall
    modifies this
    ensures state == Idle
    ensures callActive == false
  {
    state := Idle;
    callActive := false;
  }

  // Turn the phone off
  method TurnOff()
    requires state == Idle
    modifies this
    ensures state == Off
    ensures callActive == false
  {
    state := Off;
    callActive := false;
  }
}

method Main() {
  var phone := new Telephone();
  phone.TurnOn();
  phone.StartDialing();
  phone.ConnectCall();
  phone.EndCall();
  phone.TurnOff();
}