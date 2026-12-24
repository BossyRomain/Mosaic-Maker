#include "gui/main_window.h"
#include <QApplication>

int main(int argc, char* argv[])
{
  QApplication app(argc, argv);
  MainWindow   mainWindow;
  mainWindow.setWindowTitle("My Qt Application");
  mainWindow.resize(800, 600);
  mainWindow.show();
  return app.exec();
}
