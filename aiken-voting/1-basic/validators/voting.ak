use aiken/collection/list
use cardano/transaction.{InlineDatum, OutputReference, Transaction}
use election/types.{Choice, Coffee, ElectionDatum, Tea}

validator voting {
  spend(
    datum: Option<ElectionDatum>,
    choice: Choice,
    own_ref: OutputReference,
    self: Transaction,
  ) {
    expect Some(old) = datum
    // find the election box that this transaction spends
    expect Some(own_input) = transaction.find_input(self.inputs, own_ref)
    // find the new election box: the only output at the same address
    expect [new_box] = list.filter(
      self.outputs,
      fn(output) { output.address == own_input.output.address },
    )
    expect InlineDatum(new_data) = new_box.datum
    expect new: ElectionDatum = new_data
    // the condition: one more vote for the choice, nothing else changes
    let expected = when choice is {
      Tea -> ElectionDatum { ..old, tea_votes: old.tea_votes + 1 }
      Coffee -> ElectionDatum { ..old, coffee_votes: old.coffee_votes + 1 }
    }
    new == expected
  }

  else(_) {
    fail
  }
}
