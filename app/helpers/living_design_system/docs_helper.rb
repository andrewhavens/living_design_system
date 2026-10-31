module LivingDesignSystem
  module DocsHelper
    def one_of(enumerable)
      values =
        case enumerable
        when Hash
          enumerable.map do |key, value|
            "#{pretty_value(key)} (#{pretty_value(value)})"
          end
        else
          enumerable.map do |key|
            pretty_value(key)
          end
        end

      "One of #{values.to_sentence(two_words_connector: " or ", last_word_connector: ", or ")}.".html_safe
    end

    def pretty_value(val)
      case val
      when nil
        "nil"
      when Symbol
        ":#{val}"
      else
        val.to_s
      end
    end

    def design_system_highlight(source)
      Rouge::Formatters::HTML.new.format(Rouge::Lexers::ERB.new.lex(source.to_s)).html_safe
    end

    # Long-form text from a comment (a description or @note), through the configured Markdown
    # renderer, whose output is trusted as HTML. Without one, each paragraph becomes a <p>.
    def design_system_markdown(text)
      return if text.blank?

      if (markdown = LivingDesignSystem.config.markdown)
        markdown.call(text.to_s).to_s.html_safe
      else
        safe_join(text.to_s.split(/\n\s*\n/).map { |paragraph| tag.p(paragraph.squish) })
      end
    end

    # Renders an example's ERB. With rescue_example_errors on, a failing example shows its
    # error in its place, so the rest of the page still renders.
    def design_system_example(example)
      render inline: example.source
    rescue => error
      raise unless LivingDesignSystem.config.rescue_example_errors

      failure = error.cause || error
      tag.div(class: "lds-example-error", role: "alert") do
        tag.p(tag.strong(failure.class.name)) + tag.pre(failure.message)
      end
    end

    def design_system_styles_tag
      return if @design_system_styles_rendered

      @design_system_styles_rendered = true
      tag.style(LivingDesignSystem.stylesheet.html_safe, nonce: content_security_policy_nonce)
    end
  end
end
