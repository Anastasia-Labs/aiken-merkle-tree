use aiken_merkle_tree/mt.{from_list, get_proof, root}
use cardano/transaction.{OutputReference}
// /**
//  * This file contains the implementation of a spend_validator function that validates a spend transaction
//  * using a Merkle tree. It also includes a test case for the spend_validator function.
//  */
use sample.{MyDatum, MyRedeemer}

// /**
//  * Test case for the spend_validator function.
//  */
test spend_validator_1() {
  let data = ["dog", "cat", "mouse"]
  let merkle_tree = from_list(data, identity)
  let root = root(merkle_tree)
  let datum = MyDatum { merkle_root: root }
  expect Some(proof) = get_proof(merkle_tree, "cat", identity)
  let redeemer = MyRedeemer { my_proof: proof, user_data: "cat" }
  let placeholder_utxo =
    OutputReference { transaction_id: #"", output_index: 0 }

  sample.spend_validator.spend(
    Some(datum),
    redeemer,
    placeholder_utxo,
    transaction.placeholder,
  )
}
