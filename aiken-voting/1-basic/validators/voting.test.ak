use cardano/address
use cardano/assets
use cardano/transaction.{
  InlineDatum, Input, Output, OutputReference, Transaction,
}
use election/types.{Coffee, ElectionDatum, Tea}
use voting

const election_ref = OutputReference { transaction_id: "", output_index: 0 }

const election_address = address.from_script("election-script")

/// A transaction that spends the election box with datum `old`
/// and creates a new election box with datum `new`.
fn vote_tx(old: ElectionDatum, new: ElectionDatum) -> Transaction {
  Transaction {
    ..transaction.placeholder,
    inputs: [
      Input {
        output_reference: election_ref,
        output: Output {
          address: election_address,
          value: assets.from_lovelace(2_000_000),
          datum: InlineDatum(old),
          reference_script: None,
        },
      },
    ],
    outputs: [
      Output {
        address: election_address,
        value: assets.from_lovelace(2_000_000),
        datum: InlineDatum(new),
        reference_script: None,
      },
    ],
  }
}

test tea_is_accepted() {
  let old = ElectionDatum { tea_votes: 1, coffee_votes: 0 }
  let new = ElectionDatum { tea_votes: 2, coffee_votes: 0 }
  voting.voting.spend(Some(old), Tea, election_ref, vote_tx(old, new))
}

test coffee_is_accepted() {
  let old = ElectionDatum { tea_votes: 1, coffee_votes: 0 }
  let new = ElectionDatum { tea_votes: 1, coffee_votes: 1 }
  voting.voting.spend(Some(old), Coffee, election_ref, vote_tx(old, new))
}

test tea_1000_votes_rejected() fail {
  let old = ElectionDatum { tea_votes: 1, coffee_votes: 0 }
  let new = ElectionDatum { tea_votes: 1000, coffee_votes: 0 }
  voting.voting.spend(Some(old), Tea, election_ref, vote_tx(old, new))
}
