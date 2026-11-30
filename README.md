# Pydantic Tap

Homebrew formulae for Pydantic tools.

| Formula | Installs |
| --- | --- |
| `pax` | [Pax](https://github.com/pydantic/pydantic-ai/tree/main/src/pydantic_ai_pax), the terminal client for Pydantic AI agents: `brew install pydantic/tap/pax` |

`pax` needs the full name, since Homebrew's own `pax` formula is the POSIX archiver.

## How do I install these formulae?

`brew install pydantic/tap/<formula>`

Or `brew tap pydantic/tap` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "pydantic/tap"
brew "<formula>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
