// The asset manager for veb. You can use this asset manager to minify CSS and JavaScript files, combine them into a single file and to make sure the asset you're using exists.
module assets
  // Select one of the asset type alternatives in `veb.assets`. Pass to `assets.AssetManager.add()` and `assets.AssetManager.combine()`.
  pub enum AssetType

  // add an asset to the asset manager
  pub fn (s AssetManager) add(asset_type AssetType, file_path string, include_name string) !

  // cleanup_cache removes all files in the cache directory that aren't cached at the time
  // this function is called
  pub fn (s AssetManager) cleanup_cache() !

  // combine assets of type `asset_type` into a single file and return the outputted file path.
  // If you call `combine` with asset type `all` the function will return an empty string,
  // the minified files will be available at `combined_file_name`.`asset_type`
  pub fn (s AssetManager) combine(asset_type AssetType) !string

  // check if an asset is already added to the asset manager
  pub fn (s AssetManager) exists(asset_type AssetType, include_name string) bool

  // get all assets of type `asset_type`
  pub fn (s AssetManager) get_assets(asset_type AssetType) []Asset

  // handle_assets recursively walks `directory_path` and adds any assets to the asset manager
  pub fn (s AssetManager) handle_assets(directory_path string) !

  // handle_assets_at recursively walks `directory_path` and adds any assets to the asset manager.
  // The include name of assets are prefixed with `prepend`
  pub fn (s AssetManager) handle_assets_at(directory_path string, prepend string) !

  // include css/js files in your veb app from templates
  // Usage example:
  // ```html
  // @{app.am.include(.css, 'main.css')}
  // ```
  pub fn (s AssetManager) include(asset_type AssetType, include_name string) veb.RawHtml
  // minify_css trims lines while preserving selector whitespace and escaped line breaks.
  pub fn minify_css(css string) string
  // minify_js joins non-empty trimmed lines without trailing whitespace.
  pub fn minify_js(js string) string
  // Represents asset in `veb.assets`. Returned by `assets.AssetManager.get_assets()`.
  pub struct Asset {
  pub:
    // File path of `Asset`. Returned by `assets.AssetManager.get_assets()`.
    file_path string
    // Include name of `Asset`. Returned by `assets.AssetManager.get_assets()`.
    include_name string
    // Kind of `Asset`. Returned by `assets.AssetManager.get_assets()`.
    kind AssetType
    // Timestamp of the most recent content change reported by the storage service. Returned by `assets.AssetManager.get_assets()`.
    last_modified time.Time
  }
  // Represents asset manager in `veb.assets`. Available operations include `add`, `cleanup_cache` and `combine`.
  pub struct AssetManager {
  pub:

    // the directory to store the cached/combined files
    cache_dir string

    // how a combined file should be named. For example for css the extension '.css'
    // will be added to the end of `combined_file_name`
    combined_file_name string

    // when true assets will be minified
    minify bool
  }
