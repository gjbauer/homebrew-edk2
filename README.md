# gjbauer Edk2

## How do I install packages?

`brew install gjbauer/edk2/<package>`

You can also run `brew tap gjbauer/edk2` and then install by name.
Before installation, be sure to run`brew trust --formula gjbauer/edk2/<package name> 
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "gjbauer/edk2"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
