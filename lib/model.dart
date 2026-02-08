abstract class Node {}

class QuestionNode extends Node {
  final String text;
  final int yes;
  final int no;
  QuestionNode(this.text, this.yes, this.no);
}

class ResultNode extends Node {
  final String emoji;
  final String title;
  final String description;
  ResultNode(this.emoji, this.title, this.description);
}

// ===== 演習2：質問階層を1段増やしたノード構造 =====

List<Node> buildNodes() {
  final node = List<Node>.filled(15, ResultNode("", "", ""), growable: false);

  // ----- 質問ノード (0〜6) -----
  node[0] = QuestionNode("あなたは行動的ですか？", 1, 2);
  node[1] = QuestionNode("初対面の人と話すのは得意ですか？", 3, 4);
  node[2] = QuestionNode("一人で過ごす時間が好きですか？", 5, 6);

  node[3] = QuestionNode("計画を立ててから動くほうですか？", 7, 8);
  node[4] = QuestionNode("思いついたらすぐ行動に移しますか？", 9, 10);
  node[5] = QuestionNode("コツコツ作業を続けられますか？", 11, 12);
  node[6] = QuestionNode("気分で動くタイプですか？", 13, 14);

  // ----- 結果ノード (7〜14) -----
  node[7]  = ResultNode("🔥", "エネルギータイプ", "情熱的でリーダーシップを発揮しやすいタイプです。");
  node[8]  = ResultNode("🎯", "アクションタイプ", "思い切りの良さでチャンスをつかむタイプです。");
  node[9]  = ResultNode("💡", "アイデアタイプ", "ひらめきと好奇心が強いタイプです。");
  node[10] = ResultNode("🤝", "バランスタイプ", "調和を大切にする安定型です。");
  node[11] = ResultNode("🌱", "マイペースタイプ", "着実に進む努力家タイプです。");
  node[12] = ResultNode("🧱", "安定タイプ", "慎重で信頼されやすいタイプです。");
  node[13] = ResultNode("🌙", "クリエイティブタイプ", "感性豊かな表現タイプです。");
  node[14] = ResultNode("☁️", "マイワールドタイプ", "自由な発想の個性派です。");

  return node;
}
