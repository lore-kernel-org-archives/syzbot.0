Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504264;
	b=3KtaX05Np0ancl5tzYMDegEYzBj48XQ7sJDqN5CE9aajh2BQtHVP+jbt3OvFmHApdB8q
	 bvpsJdOUuylisDMcslFG7SlH02GdehJVc5cBw62ISEzrb4VR4pl+Qja+5byZbGhMbzsDH
	 vcq2bV3KdhyyvDmWR9ZbMDdYbJzGfnqkmsg8JnyU2AT+mo08ajYZSLDHKJpjQvZptyeIw
	 TctaeFMcSxP8ZTpp88YRphaw7OdgNisw1x60qNgj8B2P4O20HEA03cdyWGvHZQdMMQOIo
	 Ket50u5JzYM69WMz1FyOKvZ3jtd9kzpafsfeplPxnNG4nScYIF4o31sKoNckChHmItg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JqUBRJMrMhMsU4CH+6f4bo6mCRyflDgud8TCjNkbXek=;
	b=0KCRXETLFPPtpCUZv3EmCB/3PrVJ1xRtOUvHpQ0/srF0JjSNjkz2vCoTgjhTJw1Md/zl
	 2ZI9SXec7oHi8ehQn0FYefn8/iTm5/wcKU5H827L6FoDRgbWAH9O/PgG1ywV/H8UVObyQ
	 le5F8L9XalzEU3dsYLItbyvTkbgFzTfclcvnWzSDNzNr892Bg/m0cRKorE8uwSOC1Ujl2
	 /DjP5HYQ68ASSBdxJVF4+dpxmbDjQ2KdYzkRsHY+EYOQb21ItMvaDw18UbjQlvPXC/4od
	 hgLkASJ8WnEhUx6dCVxR9YzOSrMbIfXJh0QQEVf4WAHuMq9rYAQYM8FeYUL/PxFxsWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d7mDxi5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FFC606A33F;
	Thu, 17 Dec 2026 10:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d7mDxi5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B581B1F00936;
	Thu, 17 Dec 2026 10:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797504264;
	bh=JqUBRJMrMhMsU4CH+6f4bo6mCRyflDgud8TCjNkbXek=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d7mDxi5Zckdn8HhQnoRyhL8jR2Ia+7zdIpF7aTgwGZpnlGKq++WKDR+lOYTKQVS9O
	 53G1bw2Xt2lbd7hyxayIDieKS5OyosWDGx6eEA9Dci7ABGmwI99vsDEpszD6zdFxbO
	 X7x7+CKRKV2qdcThrTEM5eSehft2HhXKZPfcwkwQ=
Date: Thu, 17 Dec 2026 11:31:34 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Neill Kapron <nkapron@google.com>,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>, syzbot <syzbot@kernel.org>,
	linux-usb@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <2026121714-directory-doing-5370@gregkh>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
 <20261217100828.64336-1-krystianmkaniewski@gmail.com>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217100828.64336-1-krystianmkaniewski@gmail.com>

On Thu, Dec 17, 2026 at 11:08:28AM +0100, Krystian Kaniewski wrote:
> Hi,
> 
> I reviewed and tested this version. Adding Neill, who maintains the
> gadget code now, and Christian and linux-fsdevel for the VFS side.

There is no context here at all, sorry.  Please always properly quote
your emails, and don't use a LLM to write them :(
