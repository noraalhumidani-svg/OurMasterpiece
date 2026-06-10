import SwiftUI
import AVFoundation

struct CameraView: UIViewControllerRepresentable {
    @Binding var capturedImage: UIImage?

    func makeUIViewController(context: Context) -> CameraViewController {
        let vc = CameraViewController()
        vc.delegate = context.coordinator
        return vc
    }

    func updateUIViewController(_ uiViewController: CameraViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, CameraViewControllerDelegate {
        let parent: CameraView
        init(_ parent: CameraView) { self.parent = parent }

        func didCapture(image: UIImage) {
            parent.capturedImage = image
        }
    }
}

protocol CameraViewControllerDelegate: AnyObject {
    func didCapture(image: UIImage)
}

class CameraViewController: UIViewController, AVCapturePhotoCaptureDelegate {

    weak var delegate: CameraViewControllerDelegate?
    private var session = AVCaptureSession()
    private var output  = AVCapturePhotoOutput()
    private var preview: AVCaptureVideoPreviewLayer?
    private var buttonAdded = false

    override func viewDidLoad() {
        super.viewDidLoad()
        setupCamera()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        // update preview frame
        preview?.frame = view.bounds

        // add button only once after frame is set
        if !buttonAdded {
            setupCaptureButton()
            buttonAdded = true
        }
    }

    private func setupCamera() {
        session.sessionPreset = .photo

        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
              let input  = try? AVCaptureDeviceInput(device: device) else { return }

        session.addInput(input)
        session.addOutput(output)

        preview = AVCaptureVideoPreviewLayer(session: session)
        preview?.videoGravity = .resizeAspectFill
        preview?.frame = view.bounds
        view.layer.addSublayer(preview!)

        DispatchQueue.global(qos: .userInitiated).async {
            self.session.startRunning()
        }
    }

    private func setupCaptureButton() {
        let size: CGFloat = 70
        let button = UIButton(frame: CGRect(x: 0, y: 0, width: size, height: size))
        button.center = CGPoint(x: view.bounds.midX, y: view.bounds.height - 60)
        button.layer.cornerRadius = size / 2
        button.backgroundColor = UIColor.white.withAlphaComponent(0.3)
        button.layer.borderWidth = 3
        button.layer.borderColor = UIColor.white.cgColor

        let blur = UIBlurEffect(style: .systemUltraThinMaterial)
        let blurView = UIVisualEffectView(effect: blur)
        blurView.frame = button.bounds
        blurView.layer.cornerRadius = size / 2
        blurView.isUserInteractionEnabled = false
        blurView.clipsToBounds = true
        button.insertSubview(blurView, at: 0)

        button.addTarget(self, action: #selector(capturePhoto), for: .touchUpInside)
        view.addSubview(button)
    }

    @objc private func capturePhoto() {
        let settings = AVCapturePhotoSettings()
        output.capturePhoto(with: settings, delegate: self)
    }

    func photoOutput(_ output: AVCapturePhotoOutput,
                     didFinishProcessingPhoto photo: AVCapturePhoto,
                     error: Error?) {
        guard let data  = photo.fileDataRepresentation(),
              let image = UIImage(data: data) else { return }
        session.stopRunning()
        delegate?.didCapture(image: image)
    }
}
