use aiken_merkle_tree/mt.{Proof, is_member}
// /**
//  * This file contains the implementation of a spend_validator function that validates a spend transaction
//  * using a Merkle tree. It also includes a test case for the spend_validator function.
//  */

use cardano/transaction.{OutputReference, Transaction}

pub type MyDatum {
  merkle_root: ByteArray,
}

pub type MyRedeemer {
  my_proof: Proof<ByteArray>,
  user_data: ByteArray,
}

// /**
//  * The spend_validator function validates a spend transaction by checking if the user data is a member of
//  * the Merkle tree with the given Merkle root and proof.
//  *
//  * @param datum - The MyDatum object containing the Merkle root.
//  * @param redeemer - The MyRedeemer object containing the proof and user data.
//  * @param _ctx - The ScriptContext.
//  */
validator spend_validator {
  spend(
    datum: Option<MyDatum>,
    redeemer: MyRedeemer,
    _utxo: OutputReference,
    _self: Transaction,
  ) {
    expect Some(my_datum) = datum
    let MyRedeemer { my_proof, user_data } = redeemer
    is_member(my_datum.merkle_root, user_data, my_proof, identity)
  }

  else(_) {
    fail
  }
}
