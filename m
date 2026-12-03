Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282018;
	b=s37ujR+BEz03004K8qmoZt5Y/VgJK4rtOuSMi7lfBrLX2ZiEHDHbrGxVLKYsc8HVbkFG
	 timmnsW1R1RT498NAtUn7jKPpJmSotmga6dVuxwyvxZbpxhMPDkkklwY+jiYUmRG2YK0h
	 PpN1G7waAyQw1IaftPdYSbKX1+TS86SRnr9NfkHGxrvEcH5dC+ZF7f2SUNhHtR55JtDY2
	 hBY884XGU6OvAyCtygK0v4N8EXW71vCp4rAMDuhBGEGShdbXMUw2I1aBYqQEqkbgZFena
	 xiSjq/BAGVyG0UFEb1gCPmpfBNxN5l7EJR/vM4cNoqAdE7zLvEvk0DFxcZmZz/KquHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q2q/lJ/8MrVH2m/mlIkzjIjVgsgU79m2pRKG00giEYs=;
	b=W5lXq6xhwOikkiCil7wa52s650VXtQAG8vH3lrzag/B4foJYOqQEdSjlwRh+IScbAfGi
	 OiCDBbKQ86Q4yOemLI2VmSZg1DPddgX+fqcw2CoHNf+Rkxmu7cQKwjTAF3bqA81v4K701
	 v79swMd7FiqS8oGvL5nvq/IujAQ1ncxSvBxV/iVFMrr7qnWgRXiuwJkArsBM+NMaqBVd2
	 +gSzHQ6oRdca3QRG85IIzSEH1yj4n43hhBdS9JdxZVf4YMnS7Zy5H/Y+ARi7VedlqHZ5L
	 udlH4nu72Ck/9lyRBJz/EYXWMC+ARanBDXsbgJU1LAi6oxby/Y4tOC81ti5qzvPzkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oM8IS+aF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC8B606A322;
	Thu,  3 Dec 2026 07:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oM8IS+aF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08CC1F00893;
	Thu,  3 Dec 2026 07:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796282018;
	bh=Q2q/lJ/8MrVH2m/mlIkzjIjVgsgU79m2pRKG00giEYs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oM8IS+aFf5jjhP6hUtDyeogIQsByRX7dHEwiT+QvigPAyrZZMHPAxLiumgFHpTfTH
	 2xk7ToTihJc1kaandMZ4Mzv+0QDG+u6XZGJshgf026/ZsypMU8sRtGFN9KLPXGXN1d
	 Dcelay628yvODJsFD6XWOuAckyYOeOAI3nQEy/xU=
Date: Wed, 2 Dec 2026 23:13:37 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com>
Cc: heyheyco@gmail.com, krystianmkaniewski@gmail.com,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, willy@infradead.org, syzbot@lists.linux.dev,
 syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot ci] Re: xarray: fix index jumping backwards in
 xas_find_marked()
Message-Id: <20261202231337.8f42468a1d8d73f14a35af46@linux-foundation.org>
In-Reply-To: <6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
References: <20261126190847.3064508-1-heyheyco@gmail.com>
	<6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 02 Dec 2026 23:00:03 -0800 syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com> wrote:

> syzbot ci has tested the following series
> 
> [v2] xarray: fix index jumping backwards in xas_find_marked()

That's the v2 patch.  mm-new has v3.


