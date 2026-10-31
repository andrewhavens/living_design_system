module LivingDesignSystem
  class NavLink
    attr_reader :title, :url, :children

    def initialize(title:, url: nil, children: [])
      @title = title
      @url = url
      @children = children
    end

    # Links for names like "forms/field", nested by directory. Sorted by title unless `sort: false`,
    # which keeps the names' order (directories after the links).
    def self.tree(names, title_suffix: nil, path_prefix: nil, sort: true, &url_for)
      links = []
      directories = {}

      names.each do |name|
        directory, remaining = name.to_s.split("/", 2)

        if remaining
          (directories[directory] ||= []) << remaining
        else
          links << new(
            title: name.to_s.delete_suffix(title_suffix.to_s).titleize,
            url: url_for.call([path_prefix, name].compact.join("/"))
          )
        end
      end

      directories.each do |directory, nested_names|
        links << new(
          title: directory.titleize,
          children: tree(nested_names, title_suffix: title_suffix, path_prefix: [path_prefix, directory].compact.join("/"), sort: sort, &url_for)
        )
      end

      sort ? links.sort_by { |link| link.title.downcase } : links
    end
  end
end
