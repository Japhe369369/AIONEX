#include <QApplication>
#include <QMainWindow>
#include <QLabel>
#include <QVBoxLayout>

class AionexWindow : public QMainWindow {
public:
    AionexWindow(QWidget* parent = nullptr) : QMainWindow(parent) {
        setWindowTitle("AIONEX Desktop");
        setMinimumSize(800, 600);
        
        auto* central = new QWidget(this);
        auto* layout = new QVBoxLayout(central);
        
        auto* label = new QLabel("Welcome to AIONEX Desktop");
        label->setAlignment(Qt::AlignCenter);
        label->setStyleSheet("font-size: 24px;");
        
        layout->addWidget(label);
        setCentralWidget(central);
    }
};

int main(int argc, char* argv[]) {
    QApplication app(argc, argv);
    AionexWindow window;
    window.show();
    return app.exec();
}
