// VÍDEO FINAL DA WEB — monta o VideoDigitalizacao.mp4 (640×480, H.264, sem som, 18,5 s) a partir do
// vídeo original cedido pelo MIS, com os mesmos cortes e enquadramento do app 1.3 (que usa um de 192×144).
// Abertura com o selo PLAY (original a partir de 4,34 s, 6 s) + 5 trechos de 2,5 s; cada trecho sobe uma
// fração da altura, com preto embaixo, para os veículos e as pessoas caberem no monitor do jogo.
//
// Uso, na pasta da web (usa as ferramentas de vídeo da Apple que vêm com o Xcode):
//     swift ferramentas/montar_video.swift
// Outro original ou outra saída:
//     swift ferramentas/montar_video.swift "/caminho/original.mp4" "/caminho/saida.mp4"
// Se mudar a duração, atualizar CONFIG.duracaoDoVideo em js/config.js.
import AVFoundation
let web = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
let args = CommandLine.arguments
let original = args.count > 1 ? args[1]
  : web.deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("13. Vídeo original cedido pelo MIS/vidssave.com CampinasAnos 50 ou 60 480P.mp4").path
let saida = args.count > 2 ? args[2] : web.appendingPathComponent("assets/video/VideoDigitalizacao.mp4").path
guard FileManager.default.fileExists(atPath: original) else {
  print("Não achei o vídeo original do MIS em:", original); exit(1)
}
let q = CMTime(value: 1001, timescale: 30000) // um quadro a 29,97 fps
func quadros(_ n: Int) -> CMTime { CMTimeMultiply(q, multiplier: Int32(n)) }
func quadroEm(_ s: Double) -> Int { Int((s * 30000 / 1001).rounded()) }
let trechos: [(inicio: Int, duracao: Int, sobe: Double)] = [
  (130, 180, 0),                 // abertura com o selo PLAY
  (quadroEm(146.5), 75, 0.20),   // Fusca e ônibus na Catedral
  (quadroEm(216.5), 75, 0.12),   // caminhão e ônibus
  (quadroEm(469.3), 75, 0.15),   // trabalhadores derrubando a parede
  (quadroEm(323.5), 75, 0.00),   // dois homens na sacada em arcos
  (quadroEm(427.5), 75, 0.28),   // bonde
]
let sem = DispatchSemaphore(value: 0)
Task { () async -> Void in
  do {
    let asset = AVURLAsset(url: URL(fileURLWithPath: original))
    let fonte = try await asset.loadTracks(withMediaType: .video).first!
    let comp = AVMutableComposition()
    let trilha = comp.addMutableTrack(withMediaType: .video, preferredTrackID: kCMPersistentTrackID_Invalid)!
    let camada = AVMutableVideoCompositionLayerInstruction(assetTrack: trilha)
    var agora = CMTime.zero
    for t in trechos {
      try trilha.insertTimeRange(CMTimeRange(start: quadros(t.inicio), duration: quadros(t.duracao)), of: fonte, at: agora)
      camada.setTransform(CGAffineTransform(translationX: 0, y: -t.sobe * 480), at: agora)
      agora = CMTimeAdd(agora, quadros(t.duracao))
    }
    let instrucao = AVMutableVideoCompositionInstruction()
    instrucao.timeRange = CMTimeRange(start: .zero, duration: agora)
    instrucao.layerInstructions = [camada]
    instrucao.backgroundColor = CGColor(red: 0, green: 0, blue: 0, alpha: 1)
    let vc = AVMutableVideoComposition()
    vc.renderSize = CGSize(width: 640, height: 480)
    vc.frameDuration = q
    vc.instructions = [instrucao]
    let exp = AVAssetExportSession(asset: comp, presetName: AVAssetExportPreset640x480)!
    exp.videoComposition = vc
    exp.shouldOptimizeForNetworkUse = true
    try? FileManager.default.removeItem(atPath: saida)
    try await exp.export(to: URL(fileURLWithPath: saida), as: .mp4)
    print("Pronto:", saida, "(\(agora.seconds) s)")
  } catch { print("ERRO:", error) }
  sem.signal()
}
sem.wait()
