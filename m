Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228750;
	b=Kf+/HBDoJBwG6YervjHNv7NMgglLO9ZUrYI3VxxYvutf0Z+L9p5SCWzDwa0gzbxgb5li
	 5WxnxqTsnOGzI+V3Ul5NEqFfoCKaURER/yEGWfbtlgbMvcACFmZ12zezSk5qbUv1VZRWe
	 R8DOhqiSV2Yr28/cNaYsapXF4XPFX0LdIRMHULbeCVNUOB+R1yXz/CxY/caX/SwN7wcQN
	 HjN7iqXBQ/KCxGI4HLwyNaMsTL5tUry0zdtSmKqkiryW2bt+PjBl1dzzPzMgfcXod28Me
	 R6YJYigxXyRHUQBjFfSjwijVbRGVdOsL9Oc6WHFfcFT8PIZUEqRJutJW8D6Me6T8m1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228750;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:In-Reply-To:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=i/u0G3T6BR0R5PGZdETaxk8x8y0biSRAUTrzXY2f8AE=;
	b=T/en8STNhUynQfYoUMaoHOy5uuC9KUXOV67vweZZpCjE+lMJPV4nMzZxjQVxadDc2IuN
	 uryzpCrDdMaQU3AHP0cmvt4L73H7YmrZhiMy8ZcMfQ9igIm1yE1UbOLNHDKRPF4nthDG1
	 Fd5OCcQvanbgiV//OTSUbFHoNsJL0w6bDQBR0ukZ+sT3JTJDd0iL/sAQCTV9ltJqcXavH
	 EdllgbxZ7G9n+6ds58OcXis8eKchYZLzXxnzUEKAPEqMyblLBjht432TW/EWzTMsKzHmj
	 BzM8ylAs9O3Zh0iNVoQ77tsrgV0N+Z68vH+ekTsEXwWfZd/qDVz0sE+WcN9XnVAQuEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCA4606A332
	for <syzbot@lists.linux.dev>; Wed,  2 Dec 2026 16:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCA4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ea02bd004so4113944b6e.0
        for <syzbot@lists.linux.dev>; Wed, 02 Dec 2026 08:25:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228749; x=1796833549;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i/u0G3T6BR0R5PGZdETaxk8x8y0biSRAUTrzXY2f8AE=;
        b=VAzpMNDp4NkM4h18t9SflW6EolYKfyAOmtYawcENONCRAgIVlzwzkDvFgS/aL4Bdbr
         5ZPwNm2fUiprpXl+tinDnRK6/eh6RlMg4SJhe/W8aQJ+mPRNX/7Vk3Przbs2SjUiKZi5
         7gi+IHuCqZ/vsjv9g2WNEQq5SkWa1OeusJWxcJA8cIOQgcMx0EyoZVbWWxfFKoIgrA43
         HADAc1xM2EeL4QXcfCIcyap2acwUX9cJfUO8/5XLdCLybT5PcJCe7LMESm2i6ETfvGbJ
         RJT3PMi9JtcN+gfnzKGzO87/yYNbEHsLMktIAEDs9pvaP0Ve14KHxMY5I7aK0bsW95xM
         lvkg==
X-Gm-Message-State: APuU4Z9HTdVNFlQGdxefvoO2x1hCmzCMOHkuh+fk80m0Ez3sBO/81cFh
	zVKHQWFWoBeORm8Qz6MIVAA5hDSr0b1cEiiK3fXv8am4zr0PQlU2psvgBolOR56nzBmPFNUMiYQ
	Kc/WFLZCb1juHQQhUzaC4ifk2jrLtf4E+rqqjVPmU0DJEWbvMwNeQ5K9n7HM=
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fe1:b0:575:39f9:df7c with SMTP id
 5614622812f47-57a06504990mr45451318b6e.2.1796228749338; Wed, 02 Dec 2026
 08:25:49 -0800 (PST)
Date: Wed, 02 Dec 2026 08:25:49 -0800
In-Reply-To: <odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b10468d.8e3793c5.1bab8b.136d.GAE@google.com>
Subject: [syzbot ci] Re: jfs: reject inconsistent aggregate metadata
From: syzbot ci <syzbot+ci19695500f51b1102@syzkaller.appspotmail.com>
To: immersa.bartosz.chronowski@gmail.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v2] jfs: reject inconsistent aggregate metadata
https://lore.kernel.org/all/odmj36iktthfauso6sxragkluqy4sxgasldcjf2ybpwsvse6lf@gywfsr6pivyh
* [PATCH v2] jfs: reject inconsistent aggregate metadata

and found no issues.

Full report is available here:
https://ci.syzbot.org/series/cd988fbf-2544-46c7-9d93-6b558f9122ca

***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
