module UiExample
  class Engine < ::Rails::Engine
    isolate_namespace UiExample

    # Добавляем автоматическую загрузку манифеста
    initializer "ui_example.assets" do |app|
      # Пути к ассетам
      app.config.assets.paths << root.join("app", "assets", "stylesheets")

      # Прекомпиляция
      app.config.assets.precompile += %w[ui_example/application.css]

      # Автоматическое подключение манифеста плагина
      app.config.assets.configure do |env|
        env.append_path(root.join("app", "assets", "config"))
      end
    end
  end
end
