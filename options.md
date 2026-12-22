## _module\.args

Additional arguments passed to each module in addition to ones
like ` lib `, ` config `,
and ` pkgs `, ` modulesPath `\.

This option is also available to all submodules\. Submodules do not
inherit args from their parent module, nor do they provide args to
their parent module or sibling submodules\. The sole exception to
this is the argument ` name ` which is provided by
parent modules to a submodule and contains the attribute name
the submodule is bound to, or a unique generated name if it is
not bound to an attribute\.

Some arguments are already passed by default, of which the
following *cannot* be changed with this option:

 - ` lib `: The nixpkgs library\.

 - ` config `: The results of all options after merging the values from all modules together\.

 - ` options `: The options declared in all modules\.

 - ` specialArgs `: The ` specialArgs ` argument passed to ` evalModules `\.

 - All attributes of ` specialArgs `
   
   Whereas option values can generally depend on other option values
   thanks to laziness, this does not apply to ` imports `, which
   must be computed statically before anything else\.
   
   For this reason, callers of the module system can provide ` specialArgs `
   which are available during import resolution\.
   
   For NixOS, ` specialArgs ` includes
   ` modulesPath `, which allows you to import
   extra modules from the nixpkgs package tree without having to
   somehow make the module aware of the location of the
   ` nixpkgs ` or NixOS directories\.
   
   ```
   { modulesPath, ... }: {
     imports = [
       (modulesPath + "/profiles/minimal.nix")
     ];
   }
   ```

For NixOS, the default value for this option includes at least this argument:

 - ` pkgs `: The nixpkgs package set according to
   the ` nixpkgs.pkgs ` option\.



*Type:*
lazy attribute set of raw value



*Default:*

```nix
{ }
```

*Declared by:*
 - [\<nixpkgs/lib/modules\.nix>](https://github.com/NixOS/nixpkgs/blob//lib/modules.nix)



## preprocessors



Preprocessor configuration



*Type:*
attribute set of string



*Default:*

```nix
{ }
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings



Soupault settings (corresponds to soupault\.{toml,conf})



*Type:*
open submodule of attribute set of anything



*Default:*

```nix
{ }
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.build_dir



Where the output goes



*Type:*
string



*Default:*

```nix
"build"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.cache_dir



Soupault caches outputs of external programs
(page preprocessors and preprocess_element widget commands)
to speed up repeated builds\.
You can disable caching if you don’t want it, or set a different cache directory path\.



*Type:*
string



*Default:*

```nix
".soupault-cache"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.caching



Soupault caches outputs of external programs
(page preprocessors and preprocess_element widget commands)
to speed up repeated builds\.
You can disable caching if you don’t want it, or set a different cache directory path\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.clean_urls



By default, soupault uses “clean URLs”,
that is, $site_dir/page\.html is converted to $build_dir/page/index\.html
You can make it produce $build_dir/page\.html instead by changing this option to false



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.complete_page_selector



Files that contain an \<html> element are considered complete pages rather than page bodies,
even in the “website generator” mode\.
This allows you to use a unique layout for some pages and still have them processed by widgets\.



*Type:*
string



*Default:*

```nix
"html"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.debug



Display detailed debug output?



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.default_content_action



You can choose where exactly to insert the content in its parent element\.
The default is append_child, but there are more, including prepend_child and replace_content



*Type:*
string



*Default:*

```nix
"append_child"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.default_content_selector



Page content is inserted into a certain element of the page template\.
This option is a CSS selector that is used for locating that element\.
By default the content is inserted into the \<body>



*Type:*
string



*Default:*

```nix
"body"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.default_extension



All other extensions (“\.md”, “\.rst”…) are replaced, by default with “\.html”



*Type:*
string



*Default:*

```nix
"html"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.default_template_file



Website generator mode requires a page template (an empty page to insert a page body into)\.
If you use “generator_mode = false”, this file is not required\.



*Type:*
string



*Default:*

```nix
"templates/main.html"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.doctype



If a page does not have a document type declaration, force it to HTML5
With keep_doctype=false, soupault will replace existing declarations with it too



*Type:*
string



*Default:*

```nix
"<!DOCTYPE html>"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.generator_mode



Soupault can work as a website generator or an HTML processor\.

In the “website generator” mode, it considers files in site/ page bodies
and inserts them into the empty page template stored in templates/main\.html

Setting this option to false switches it to the “HTML processor” mode
when it considers every file in site/ a complete page and only runs it through widgets/plugins\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.ignore_extensions



Page files with these extensions are ignored\.



*Type:*
list of string



*Default:*

```nix
[
  "draft"
]
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.keep_doctype



If a page already has a document type declaration, keep the declaration



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.keep_extensions



If you set clean_urls=false,
file names with “\.html” and “\.htm” extensions are left unchanged\.



*Type:*
list of string



*Default:*

```nix
[
  "html"
  "htm"
]
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_extensions



Soupault has built-in support for CommonMark with extensions\.
If you use Markdown and want to use the built-in parser,
use this option to specify file extensions
that you want to be interpreted as Markdown files\.



*Type:*
list of string



*Default:*

```nix
[
  "md"
]
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_math_delimiters_html



When using built-in support for CommonMark, by default Soupault will render math
delimiters as ` \[ \] ` and ` \( \) `,
Instead you can tell Soupault to render them as HTML
(span\.math-inline, span\.math-display or div\.math-display)



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_smart_apostrophe



Replace ’ with ’



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_smart_dashes



Replace — and – with — and –



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_smart_ellipsis



Replace “…” with …



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_smart_punctuation



By default, Soupault uses “smart punctuation” when rendering Markdown



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_smart_quotes



You can disable individual punctuation substitutions
if you only want some of them but not all

Replace \`\` and ‘’ with “ and ”



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.markdown_strict_commonmark



Soupault enables Markdown extensions such as tables, strike-through, etc\.
by default but you can disable them if you want and stick to strict CommonMark



*Type:*
boolean



*Default:*

```nix
false
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.page_character_encoding



Soupault supports a variety of page source character encodings,
the default encoding is UTF-8



*Type:*
string



*Default:*

```nix
"utf-8"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.page_file_extensions



Files inside the site/ directory can be treated as pages or static assets,
depending on the extension\.

Files with extensions from this list are considered pages and processed\.
All other files are copied to build/ unchanged\.

Note that for formats other than HTML, you need to specify an external program
for converting them to HTML (see below)\.



*Type:*
list of string



*Default:*

```nix
[
  "htm"
  "html"
]
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.plugin_dirs



Plugins can be either automatically discovered or loaded explicitly\.
By default discovery is enabled and the place where soupault is looking is the plugins/ subdirectory
in your project\.
E\.g\., a file at plugins/my-plugin\.lua will be registered as a widget named “my-plugin”\.



*Type:*
list of string



*Default:*

```nix
[
  "plugins"
]
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.plugin_discovery



Plugins can be either automatically discovered or loaded explicitly\.
By default discovery is enabled and the place where soupault is looking is the plugins/ subdirectory
in your project\.
E\.g\., a file at plugins/my-plugin\.lua will be registered as a widget named “my-plugin”\.



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.pretty_print_html



Insert whitespace into HTML for better readability
When set to false, the original whitespace (if any) will be preserved as is



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.site_dir



Where input files (pages and assets) are stored\.



*Type:*
string



*Default:*

```nix
"site"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.site_url



You can specify the base URL for links in automatically generated indices,
or leave it empty if you prefer links relative to the site root like “/about”



*Type:*
null or string



*Default:*

```nix
null
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.soupault_version



Soupault version that the config was written/generated for
Trying to process this config with an older version will result in an error message



*Type:*
string



*Default:*

```nix
"5.3.0"
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## settings\.verbose



Display progress?



*Type:*
boolean



*Default:*

```nix
true
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)



## widgets



Widget configuration



*Type:*
attribute set of attribute set of anything



*Default:*

```nix
{ }
```

*Declared by:*
 - [/Users/will/Documents/Projects/soupault\.nix/soupault-nix/module\.nix](file:///Users/will/Documents/Projects/soupault.nix/soupault-nix/module.nix)


