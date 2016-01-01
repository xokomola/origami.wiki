## Simple extractor examples

> These must be revised for 0.6

### extract-1.xq

Demonstrates that `xf:extract` orders nodes in document order.

See: <a
href="https://github.com/xokomola/origami/blob/master/examples/extract-1.xq">source</a>

### extract-2.xq

Demonstrates that `xf:extract` returns no duplicates.

See: <a
href="https://github.com/xokomola/origami/blob/master/examples/extract-2.xq">source</a>

### extract-3.xq

Demonstrates that `xf:extract` returns only the outermost nodes
matched by default. Use `xf:extract-inner` in case you want to select
only the inner-most nodes matched. The default is also available as
`xf:extract-outer`.

See: <a
href="https://github.com/xokomola/origami/blob/master/examples/extract-3.xq">source</a>

## Screen scraping - Get code samples from blog post

Defines an extractor that lists all code examples from a blog post.

See: <a
href="https://github.com/xokomola/origami/blob/master/examples/code-samples.xq">source</a>

## Screen scraping - The New York Times

Pick out news stories from the homepage of the New York Times. Based
on an [example][nolen-scrape] in an Enlive tutorial by David Nolen.

See: <a
href="https://github.com/xokomola/origami/blob/master/examples/ny-times.xq">source</a>

## Identity transform

See: <a
href="https://github.com/xokomola/origami/blob/master/examples/identity.xq">source</a>

## A simple transformer - uppercase elements and attributes

Transforms all elements and attributes turning them into uppercase.

See: <a 
href="https://github.com/xokomola/origami/blob/master/examples/uppercase.xq">source</a>

## XQuery transformation example from wikibooks

An XSLT-like transformation example. Note that the performance is
abysmal. No doubt it can be improved but it does show that this type
of transformation is not very well suited for Origami.

See: <a
href="https://github.com/xokomola/origami/blob/master/examples/coupland.xq">source</a>

For comparison a <a
href="https://github.com/xokomola/origami/blob/master/examples/coupland-original.xq">working
example<a/> of the original code. This runs at light-speed compared to
my Origami example.


## HTML Templating example

An HTML view template composed from different HTML templates.
[Example][origami-3] described in more detail on my blog.

### Standalone: nolen.xq

See: <a href="https://github.com/xokomola/origami/blob/master/examples/nolen.xq">source</a>

### Using RESTXQ: nolen_rest.xqm

See: <a href="https://github.com/xokomola/origami/blob/master/examples/nolen_rest.xqm">source</a>


[origami-3]: http://xokomola.com/2014/12/23/xquery-origami-3.html
[nolen-scrape]: https://github.com/swannodette/enlive-tutorial/#your-third-scrape--the-new-york-times
 
