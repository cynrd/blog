# Tea or coffee election in Aiken

Code for a series of posts on [verificationglasses.wordpress.com](https://verificationglasses.wordpress.com) about writing and testing a Cardano validator in Aiken. Each folder is a complete project for one post.

- `1-basic`: a validator with one condition: a vote adds exactly one vote for tea or for coffee.

## Install Aiken

The code uses Aiken v1.1.24. Aiken is installed with `aikup`.

macOS and Linux:

    curl --proto '=https' --tlsv1.2 -LsSf https://install.aiken-lang.org | sh

Windows (PowerShell):

    powershell -c "irm https://windows.aiken-lang.org | iex"

Then install the version used here and check it:

    aikup install v1.1.24
    aiken --version

More options are on the [installation page](https://aiken-lang.org/installation-instructions).

## Run the tests

Go into the folder of a post and run all its tests:

    cd 1-basic
    aiken check

The first run downloads the dependencies. To run only the tests whose name contains some text:

    aiken check -m tea
